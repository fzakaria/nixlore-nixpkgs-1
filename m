From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uxn: mark as broken for Darwin
Date: Wed, 28 Feb 2024 10:28:24 +0000
Message-ID: <291631.rc1505722407@nixpkgs.nixlore.dev>
In-Reply-To: <291631.patch.2dfeca2f8afb@nixpkgs.nixlore.dev>
References: <291631@nixpkgs.nixlore.dev> <291631.patch.2dfeca2f8afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291631#discussion_r1505722407
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ux/uxn/package.nix b/pkgs/by-name/ux/uxn/package.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "uxn";
> -  version = "unstable-2024-02-15";
> +  version = "0-unstable-2024-02-15";

1. This was unrelated to the PR & commit title.
2. Just slapping a `0` in there for the sake of being guideline-conformant is wrong. Correct version would've been `1.0-unstable-2024-02-15`.
