From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: add package option
Date: Thu, 04 Jan 2024 12:17:55 +0000
Message-ID: <278490.c1877004939@nixpkgs.nixlore.dev>
In-Reply-To: <278490@nixpkgs.nixlore.dev>
References: <278490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278490#issuecomment-1877004939
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
● display-manager.service - Display Manager
     Loaded: loaded (/etc/systemd/system/display-manager.service; linked; preset: enabled)
     Active: active (running) since Thu 2024-01-04 13:12:14 CET; 1min 46s ago
    Process: 1531 ExecStartPre=/nix/store/5mkgyyfappqwj202my9f3ajwcs9ywv3y-unit-script-display-manager-pre-start/bin/display-manager-pre-start (code=exited, status=0/SUCCESS)
   Main PID: 1546 (.sddm-wrapped)
         IP: 0B in, 0B out
         IO: 3.8M read, 0B written
      Tasks: 2 (limit: 38161)
     Memory: 5.5M
        CPU: 33ms
     CGroup: /system.slice/display-manager.service
             └─1546 /run/current-system/sw/bin/sddm

Jan 04 13:12:14 tranquility sddm[1546]: Loading theme configuration from "/run/current-system/sw/share/sddm/themes/breeze/theme.conf"
Jan 04 13:12:14 tranquility sddm[1546]: Greeter starting...
Jan 04 13:12:14 tranquility sddm-helper[1569]: [PAM] Starting...
Jan 04 13:12:14 tranquility sddm-helper[1569]: [PAM] Authenticating...
Jan 04 13:12:14 tranquility sddm-helper[1569]: [PAM] returning.
Jan 04 13:12:14 tranquility sddm[1546]: Greeter session started successfully
Jan 04 13:12:14 tranquility sddm-helper[1569]: [PAM] Closing session
Jan 04 13:12:14 tranquility sddm-helper[1569]: [PAM] Ended.
Jan 04 13:12:14 tranquility sddm[1546]: Auth: sddm-helper exited successfully
Jan 04 13:12:14 tranquility sddm[1546]: Greeter stopped. SDDM::Auth::HELPER_SUCCESS
```
