From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intentrace: init at 0.2.4
Date: Sun, 10 Nov 2024 09:26:26 +0000
Message-ID: <354843.rc1835637148@nixpkgs.nixlore.dev>
In-Reply-To: <354843.patch.48d9ef212d12@nixpkgs.nixlore.dev>
References: <354843@nixpkgs.nixlore.dev> <354843.patch.48d9ef212d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354843#discussion_r1835637148
X-GitHub-Login: FliegendeWurst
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

I think the finalAttrs pattern is recommended over `rec`
