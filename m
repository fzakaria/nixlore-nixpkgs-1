From: "ReLoneR1" <ReLoneR1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yandex-music
Date: Wed, 20 Nov 2024 23:28:19 +0000
Message-ID: <357707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357707
X-GitHub-Login: ReLoneR1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Build log

```
Yandex_Music_x64_5.23.2.exe> 
Yandex_Music_x64_5.23.2.exe> trying https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_x64_5.23.2.exe
Yandex_Music_x64_5.23.2.exe>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Yandex_Music_x64_5.23.2.exe>                                  Dload  Upload   Total   Spent    Left  Speed
source> 
source> trying https://github.com/cucumber-sp/yandex-music-linux/archive/v5.23.2.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100 32747    0 32747    0     0  41401      0 --:--:-- --:--:-- --:--:-- 41401
source> unpacking source archive /build/v5.23.2.tar.gz

error: hash mismatch in fixed-output derivation '/nix/store/pdhksca500hy2m17jc643cqfwpzsfsi0-source.drv':
         specified: sha256-nhy4D2PgTMsQOs8hPY39Z+I+Tldgf1ASZbatfxWqNTw=
            got:    sha256-ch9pqn6BrO54mCdExluv2lGkmu5q6Vy2/OcNJKbslTo=
error: 1 dependencies of derivation '/nix/store/q30kb16rk4n01236knfgvz7xvhxag040-yandex-music-5.23.2.drv' failed to build

```

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 24.11 (Vicuna), 24.11.20241120.f9b7580`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/11xq12mrcpqn7gpkrmf5sm26f48ny7yc-source`
```

## Notify maintainers
@ein-shved 
@cucumber-sp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357707
