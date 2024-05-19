From: "upidapi" <upidapi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imhex doesn't work on wayland
Date: Sun, 19 May 2024 19:28:23 +0000
Message-ID: <312970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312970
X-GitHub-Login: upidapi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running imhex on wayland causes it to instantly crash

### Terminal output:
```
[nix-shell:~]$ imhex
[21:16:04] [INFO]  [main | Main]               Welcome to ImHex 1.33.2!
[21:16:04] [INFO]  [main | Main]               Compiled using commit Unknown@Unknown
[21:16:04] [INFO]  [main | Main]               Running on Linux 6.6.30 #1-NixOS SMP PREEMPT_DYNAMIC Thu May  2 14:32:50 UTC 2024 (x86_64)
[21:16:04] [FATAL] [main | Main]               Failed to initialize GLFW!
```

### Steps To Reproduce
1. nix-shell -p imhex
2. imhex

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240515.33d1e75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/0qd773b63yg8435w8hpm13zqz7iipcbs-source`
```

@kashw2 @cafkafk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312970
