#Requires AutoHotkey v2.0
#SingleInstance Force

; ==============================================================================
; 데스크톱 전환 단축키(Ctrl + Win + ← / →) 감지 시 작업표시줄 테마 자동 전환
; - 데스크톱 1(왼쪽) : 다크 작업표시줄  (0)
; - 데스크톱 2(오른쪽): 라이트 작업표시줄 (1)
; ※ ~ 접두사: 원래 키 동작(데스크톱 이동)은 그대로 두고 테마 변경만 덧붙임
; ==============================================================================

; Ctrl + Win + ← (데스크톱 1로 이동 → 다크 작업표시줄)
~^#Left:: SetSystemTheme(0)

; Ctrl + Win + → (데스크톱 2로 이동 → 라이트 작업표시줄)
~^#Right:: SetSystemTheme(1)

; 작업표시줄·시작 메뉴 테마 변경 (0: 다크, 1: 라이트)
SetSystemTheme(themeValue) {
    regPath := "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize"
    RegWrite(themeValue, "REG_DWORD", regPath, "SystemUsesLightTheme")

    ; 모든 창에 WM_SETTINGCHANGE(0x1A) 알림 (HWND_BROADCAST=0xFFFF, SMTO_ABORTIFHUNG=2, 1000ms)
    DllCall("SendMessageTimeout", "Ptr", 0xFFFF, "UInt", 0x1A, "Ptr", 0
          , "Str", "ImmersiveColorSet", "UInt", 2, "UInt", 1000, "Ptr", 0)
}
