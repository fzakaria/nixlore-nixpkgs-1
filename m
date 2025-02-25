From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter329: init at 3.29.2
Date: Tue, 25 Feb 2025 04:17:53 +0000
Message-ID: <384617.c2680398266@nixpkgs.nixlore.dev>
In-Reply-To: <384617@nixpkgs.nixlore.dev>
References: <384617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384617#issuecomment-2680398266
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
flutter-engine-source> [0:00:07] Initialized empty Git repository in /nix/store/lwzx652vcn3ha584cvxdma3bg4b6ms8f-flutter-engine-source-f73bfc4522dd0bc87bbcdb4bb3088082755c5e87-aarch64-linux-aarch64-linux/src/flutter/.git/
flutter-engine-source> [0:00:07] fatal: remote error: upload-pack: not our ref f73bfc4522dd0bc87bbcdb4bb3088082755c5e87
flutter-engine-source> [0:00:10] fatal: remote error: upload-pack: not our ref f73bfc4522dd0bc87bbcdb4bb3088082755c5e87
flutter-engine-source> ----------------------------------------
flutter-engine-source> Error: Command 'git -c core.deltaBaseCacheLimit=2g fetch origin f73bfc4522dd0bc87bbcdb4bb3088082755c5e87 --no-tags --depth=1' returned non-zero exit status 128 in /nix/store/lwzx652vcn3ha584cvxdma3bg4b6ms8f-flutter-engine-source-f73bfc4522dd0bc87bbcdb4bb3088082755c5e87-aarch64-linux-aarch64-linux/src/flutter
flutter-engine-source>
flutter-engine-source>
flutter-engine-source> Warnings:
flutter-engine-source> Conflicting directory /nix/store/lwzx652vcn3ha584cvxdma3bg4b6ms8f-flutter-engine-source-f73bfc4522dd0bc87bbcdb4bb3088082755c5e87-aarch64-linux-aarch64-linux/src/flutter moved to /nix/store/lwzx652vcn3ha584cvxdma3bg4b6ms8f-flutter-engine-source-f73bfc4522dd0bc87bbcdb4bb3088082755c5e87-aarch64-linux-aarch64-linux/_bad_scm/src/flutterzzva56lv.
flutter-engine-source>
flutter-engine-source>
```
This is an interesting failure.
