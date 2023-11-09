From: "Kojuma04" <Kojuma04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Games fail to start in Steam when setting gamescope in Launch Options
Date: Thu, 09 Nov 2023 23:56:47 +0000
Message-ID: <266551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266551
X-GitHub-Login: Kojuma04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Games fail to start when setting gamescope in Steam launch options, but only when using `programs.gamescope.enable = true`, it works normally when installing gamescope via `environment.systemPackages`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `programs.gamescope.enable = true` in configuration.nix
2. set `gamescope -- %command%` in Steam Launch options
3. try to start a game

### Expected behavior
Game starts normally but inside a gamescope session.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266551
