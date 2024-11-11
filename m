From: "cloudripper" <cloudripper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intentrace: init at 0.2.4
Date: Mon, 11 Nov 2024 03:09:33 +0000
Message-ID: <354843.rc1835903705@nixpkgs.nixlore.dev>
In-Reply-To: <354843.rc1835637148@nixpkgs.nixlore.dev>
References: <354843@nixpkgs.nixlore.dev> <354843.rc1835637148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354843#discussion_r1835903705
X-GitHub-Login: cloudripper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intentrace/package.nix b/pkgs/by-name/in/intentrace/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

I went with '_let ... in_' pattern to replace rec. Let me know if that meets convention.
