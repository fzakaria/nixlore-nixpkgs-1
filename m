From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update mypy to version 1.10.0
Date: Wed, 05 Jun 2024 22:46:37 +0000
Message-ID: <317301.c2151083551@nixpkgs.nixlore.dev>
In-Reply-To: <317301@nixpkgs.nixlore.dev>
References: <317301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317301#issuecomment-2151083551
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the nixos test-driver type check, and is therefore a channel blocker.

```
 ## run mypy
 test_driver/driver.py:109: error: No return value expected  [return-value]
 Found 1 error in 1 file (checked 8 source files)
