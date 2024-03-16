From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vesktop: 1.5.0 -> 1.5.1
Date: Sat, 16 Mar 2024 09:58:59 +0000
Message-ID: <296306.rc1527145006@nixpkgs.nixlore.dev>
In-Reply-To: <296306.patch.9552ed829865@nixpkgs.nixlore.dev>
References: <296306@nixpkgs.nixlore.dev> <296306.patch.9552ed829865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296306#discussion_r1527145006
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -24,7 +24,7 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "vesktop";
> -  version = "1.5.0";
> +  version = "1.5.1";
>  
>    src = fetchFromGitHub {

you also need to update the hash of the `src`
