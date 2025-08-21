@echo off
chcp 65001 >nul
echo ================== 침해사고 초기 분석 스크립트 ==================

:: 날짜 및 시간 기록
echo -------- 날짜/시간 --------
date /t
time /t

:: 시스템 정보
echo -------- 시스템 정보 (psinfo) --------
psinfo -h -s -d > system_info.txt

echo -------- Uptime --------
uptime >> system_info.txt

echo -------- IP 구성 --------
ipconfig /all >> network_info.txt

echo -------- 현재 접속된 세션 --------
net sess >> session_info.txt

:: 네트워크 정보
echo -------- 포트 정보 --------
netstat -na >> network_info.txt

echo -------- Promiscuous 모드 탐지 --------
promiscdetect >> network_info.txt

:: 사용자 정보
echo -------- 로그인 사용자 정보 --------
ntlast -f >> user_info.txt

echo -------- 사용자 계정 정보 --------
net user >> user_info.txt

echo -------- 관리자 그룹 정보 --------
net localgroup administrators >> user_info.txt

:: 서비스 및 프로세스 정보
echo -------- 서비스 정보 --------
net start >> service_info.txt

echo -------- 프로세스 정보 --------
pslist -t >> process_info.txt

echo -------- DLL 로딩 정보 --------
listdll >> process_info.txt

echo -------- 핸들 정보 --------
handle >> process_info.txt

:: 공유 및 그룹 정보
echo -------- 공유 정보 --------
net share >> user_info.txt

echo -------- 도메인 그룹 정보 --------
net group >> user_info.txt

echo -------- 로컬 그룹 정보 --------
net localgroup >> user_info.txt

:: 포트별 서비스 정보
echo -------- 포트별 서비스 정보 --------
fport /i >> network_info.txt

echo ================== 분석 완료. 결과 파일에 저장됨 ==================
pause
