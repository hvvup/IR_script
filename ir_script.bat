@echo off
mkdir C:\IR
echo 수집 시작 >> C:\IR\log.txt

rem 시스템 정보
systeminfo > C:\IR\systeminfo.txt
ipconfig /all > C:\IR\network_config.txt

rem 네트워크 상태
netstat -anob > C:\IR\netstat.txt

rem 실행 중인 프로세스
tasklist /v > C:\IR\tasklist.txt

rem 사용자 로그인 정보
query user > C:\IR\user_sessions.txt

rem 최근 이벤트 로그
wevtutil qe System /c:100 > C:\IR\system_events.txt
wevtutil qe Security /c:100 > C:\IR\security_events.txt

echo 수집 완료 >> C:\IR\log.txt
pause
