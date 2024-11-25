From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lib/test-driver:_fix_linting_after_compat?= =?utf-8?q?ibility_clean=E2=80=90up?=
Date: Mon, 25 Nov 2024 17:30:22 +0000
Message-ID: <359060.rc1857011008@nixpkgs.nixlore.dev>
In-Reply-To: <359060.patch.d490680530a8@nixpkgs.nixlore.dev>
References: <359060@nixpkgs.nixlore.dev> <359060.patch.d490680530a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359060#discussion_r1857011008
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -8,8 +8,6 @@
>  from pathlib import Path
>  from typing import Any
>  
> -from colorama import Fore, Style
> -

I double checked, `colorama` is still used in `logger.py`, so we can't remove it as a nix dep entirely.
