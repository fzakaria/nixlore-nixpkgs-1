From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] construct: init at 0.1.0
Date: Sat, 17 Feb 2024 08:07:38 +0000
Message-ID: <289114.rc1493265145@nixpkgs.nixlore.dev>
In-Reply-To: <289114.patch.891957097744@nixpkgs.nixlore.dev>
References: <289114@nixpkgs.nixlore.dev> <289114.patch.891957097744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289114#discussion_r1493265145
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/construct/package.nix b/pkgs/by-name/co/construct/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, boost
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "construct";
> +  version = "master";

here is a guide to what version should be

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
