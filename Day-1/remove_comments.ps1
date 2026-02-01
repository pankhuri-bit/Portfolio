$targetDir = "c:\Users\vishi\Downloads\DSA-100-Days-Of-Code-UPES-main"
$files = Get-ChildItem -Path $targetDir -Recurse -Include *.c,*.cpp
$pattern = '(".*?"|''.*?'')|(/\*.*?\*/|//[^\r\n]*)'

$evaluator = [System.Text.RegularExpressions.MatchEvaluator] {
    param($match)
    if ($match.Groups[2].Success) { return "" }
    return $match.Groups[1].Value
}

$count = 0
foreach ($file in $files) {
    if ($file.FullName -match "\\\.git\\") { continue }
    
    $content = [System.IO.File]::ReadAllText($file.FullName)
    $newContent = [System.Text.RegularExpressions.Regex]::Replace($content, $pattern, $evaluator, [System.Text.RegularExpressions.RegexOptions]::Singleline)
    
    if ($content -ne $newContent) {
        [System.IO.File]::WriteAllText($file.FullName, $newContent)
        $count++
    }
}

Write-Output "Removed comments from $count files."
