From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_furmark_2.3.0.0_=E2=86=92_2.7.0.0?=
Date: Thu, 10 Jul 2025 21:09:06 +0000
Message-ID: <391384.c3059092479@nixpkgs.nixlore.dev>
In-Reply-To: <391384@nixpkgs.nixlore.dev>
References: <391384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391384#issuecomment-3059092479
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to update it (using patch from https://github.com/NixOS/nixpkgs/issues/391384#issuecomment-2799080935) and versions 2.8.0, 2.8.1, 2.8.2 (the latest at the moment of writing) consistently crash with

```sh
$ ./result/bin/FurMark_GUI
fish: Job 1, './result/bin/FurMark_GUI' terminated by signal SIGSEGV (Address boundary error)
$ ./result/bin/furmark --disable-traces --demo furmark-vk
fish: Job 1, './result/bin/furmark --disable-…' terminated by signal SIGSEGV (Address boundary error)
```

So new versions are still broken, no idea why
