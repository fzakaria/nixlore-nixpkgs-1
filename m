From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: 4.2.4 -> 4.2.8
Date: Fri, 17 Jan 2025 19:12:13 +0000
Message-ID: <374609.c2599027681@nixpkgs.nixlore.dev>
In-Reply-To: <374609@nixpkgs.nixlore.dev>
References: <374609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374609#issuecomment-2599027681
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Segfaults for me:

```console
nixpkgs ❯ ./result/bin/ente_auth 

(ente_auth:299138): Atk-CRITICAL **: 20:11:36.907: atk_socket_embed: assertion 'plug_id != NULL' failed
flutter:  [ente_logging] [INFO] [2025-01-17 20:11:37.091903] log file for today: File: '/home/gep/.local/share/io.ente.auth/logs/2025-1-17.txt' with prefix 
flutter: [ente_logging] [INFO] [2025-01-17 20:11:37.091903] app version: '4.0.2+402'
flutter: [ente_logging] [INFO] [2025-01-17 20:11:37.091903] 
flutter:  [main] [INFO] [2025-01-17 20:11:37.092167] Starting app in foreground
flutter:  [Configuration] [INFO] [2025-01-17 20:11:37.122367] Skipping temp folder clear
flutter:  [AuthenticatorService] [INFO] [2025-01-17 20:11:37.973500] Sync
flutter:  [AuthenticatorService] [INFO] [2025-01-17 20:11:37.973589] Initiating remote to local sync
flutter:  [AuthenticatorService] [INFO] [2025-01-17 20:11:37.973612] Current sync is 1731604897622483
zsh: segmentation fault (core dumped)  ./result/bin/ente_auth
```
