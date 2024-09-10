From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_gcc:_gcc=5F13_=E2=86=92_gcc=5F14?=
Date: Tue, 10 Sep 2024 14:40:38 +0000
Message-ID: <340612.rc1752123093@nixpkgs.nixlore.dev>
In-Reply-To: <340612.patch.e9cdb2274152@nixpkgs.nixlore.dev>
References: <340612@nixpkgs.nixlore.dev> <340612.patch.e9cdb2274152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340612#discussion_r1752123093
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14895,7 +14895,7 @@ with pkgs;
>  
>    default-gcc-version =
>      if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
> -    else 13;
> +    else 14;

Agree with @emilazy on Matrix that this upgrade of `default-gcc-version` deserves a little something in the release notes for 24.11.
