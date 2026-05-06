cd $HOME\Desktop
$BASE = "https://raw.githubusercontent.com/huongctu/Class-AI-Agent/refs/heads/claude/asia-internationalization-performance-2cYgO/papers/p3-singapore/manuscript"
iwr "$BASE/Manuscript_Blinded_MIR_2_revised.docx.b64.part00" -OutFile p3_00.txt
iwr "$BASE/Manuscript_Blinded_MIR_2_revised.docx.b64.part01" -OutFile p3_01.txt
$b64 = (Get-Content p3_00.txt -Raw).Trim() + (Get-Content p3_01.txt -Raw).Trim()
[IO.File]::WriteAllBytes("Manuscript_Blinded_MIR_2_revised.docx", [Convert]::FromBase64String($b64))
del p3_*.txt
dir Manuscript_Blinded_MIR_2_revised.docx
