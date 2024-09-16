From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: set pname+version
Date: Mon, 16 Sep 2024 14:14:14 +0000
Message-ID: <342317.rc1761248364@nixpkgs.nixlore.dev>
In-Reply-To: <342317.patch.8f1e2b148f8f@nixpkgs.nixlore.dev>
References: <342317@nixpkgs.nixlore.dev> <342317.patch.8f1e2b148f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342317#discussion_r1761248364
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
> @@ -93,7 +93,8 @@ let
>    };
>  
>    buildRootOnlyAttrs = baseAttrs // {
> -    name = pname + "-build-root-" + version;
> +    pname = pname + "-build-root";

checked that this indeed leads to `icu4c-build-root-74.2` for `icu.buildRootOnly`
