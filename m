From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: 38.105.2 -> 39.42.4
Date: Tue, 10 Dec 2024 16:53:48 +0000
Message-ID: <361090.rc1878470433@nixpkgs.nixlore.dev>
In-Reply-To: <361090.rc1878438039@nixpkgs.nixlore.dev>
References: <361090@nixpkgs.nixlore.dev> <361090.rc1878438039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361090#discussion_r1878470433
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
> @@ -20,13 +21,13 @@ let
> [...]
>    pname = "renovate";
> -  version = "38.105.2";
> +  version = "39.42.4";
>  
>    src = fetchFromGitHub {
>      owner = "renovatebot";
>      repo = "renovate";
>      rev = "refs/tags/${finalAttrs.version}";

TIL, thats cool, thanks!
