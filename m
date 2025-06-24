From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ut1999:_469d_=E2=86=92_469e-rc8?=
Date: Tue, 24 Jun 2025 20:17:32 +0000
Message-ID: <418715.rc2164823306@nixpkgs.nixlore.dev>
In-Reply-To: <418715.rc2163738939@nixpkgs.nixlore.dev>
References: <418715@nixpkgs.nixlore.dev> <418715.rc2163738939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418715#discussion_r2164823306
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -21,23 +21,24 @@
>  }:
>  
>  let
> -  version = "469d";
> +  version = "469e";
> +  version-suffix = "-rc8";

I merged the versions now, and implemented logic for slicing the version if a suffix is present. This builds for me, and should build for other arches likewise.
