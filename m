From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] construct: init at 0.1.0
Date: Sat, 17 Feb 2024 22:55:33 +0000
Message-ID: <289114.rc1493457667@nixpkgs.nixlore.dev>
In-Reply-To: <289114.rc1493450132@nixpkgs.nixlore.dev>
References: <289114@nixpkgs.nixlore.dev> <289114.rc1493450132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289114#discussion_r1493457667
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/construct/package.nix b/pkgs/by-name/co/construct/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, boost
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "construct";
> +  version = "0-unstable-2024-01-16";

I see, that's new convention: https://github.com/NixOS/nixpkgs/commit/cb89165fb9a5e80a05356af4d75ed826d7d417e0.
