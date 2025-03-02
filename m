From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flet-client-flutter: 0.26.0 -> 0.27.4
Date: Sun, 02 Mar 2025 11:49:26 +0000
Message-ID: <386326.c2692694005@nixpkgs.nixlore.dev>
In-Reply-To: <386326@nixpkgs.nixlore.dev>
References: <386326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386326#issuecomment-2692694005
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW there is a nice addition they introduced

```shell
lucasew@riverwood ~ 0$ nix run github:r-ryantm/nixpkgs/auto-update/flet-client-flutter#python3Packages.flet-cli doctor
✔ Flet Version: 0.27.4
✔ Python Version: 3.12.9 (main, Feb  4 2025, 14:38:38) [GCC 14.2.1 20241116]
✔ Operating System: Linux 6.6.75 (#1-NixOS SMP PREEMPT_DYNAMIC Sat Feb  1 17:37:57 UTC 2025)
```
