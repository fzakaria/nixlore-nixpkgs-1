From: "kwaa" <kwaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airi: init at 0.7.0
Date: Sun, 06 Jul 2025 04:12:33 +0000
Message-ID: <420632.rc2187970792@nixpkgs.nixlore.dev>
In-Reply-To: <420632@nixpkgs.nixlore.dev>
References: <420632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420632#discussion_r2187970792
X-GitHub-Login: kwaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airi-tamagotchi/package.nix b/pkgs/by-name/ai/airi-tamagotchi/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +rustPlatform.buildRustPackage (final: {
> +  pname = "airi-tamagotchi";
> +  version = "0.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "moeru-ai";
> +    repo = "airi";
> +    rev = "0e907295ab1dc9dc717885a598b8011d9fe76619";

Why not just use `refs/tags/v${version}`?
