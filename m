From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump unl0kr to version 2.0.3
Date: Wed, 04 Sep 2024 17:01:37 +0000
Message-ID: <339575.rc1744137868@nixpkgs.nixlore.dev>
In-Reply-To: <339575.patch.b95a801c9ae1@nixpkgs.nixlore.dev>
References: <339575@nixpkgs.nixlore.dev> <339575.patch.b95a801c9ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339575#discussion_r1744137868
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unl0kr/package.nix b/pkgs/by-name/un/unl0kr/package.nix
> @@ -14,17 +14,19 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "unl0kr";
> -  version = "2.0.0";
> +  version = "unl0kr-2.0.3";

please revert this version name change. only change it to `2.0.3`
