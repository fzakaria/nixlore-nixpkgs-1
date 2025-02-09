From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bevy_cli: init at v0.1.0
Date: Sun, 09 Feb 2025 05:40:44 +0000
Message-ID: <380472.rc1948013492@nixpkgs.nixlore.dev>
In-Reply-To: <380472.rc1947996374@nixpkgs.nixlore.dev>
References: <380472@nixpkgs.nixlore.dev> <380472.rc1947996374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380472#discussion_r1948013492
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_cli/package.nix b/pkgs/by-name/be/bevy_cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "bevy_cli";
> +  version = "v0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "TheBevyFlock";
> +    repo = "bevy_cli";
> +    rev = "lint-${version}";

The tag is called `lint-v0.1.0` 😵‍💫

https://github.com/TheBevyFlock/bevy_cli/releases/tag/lint-v0.1.0

I think this is due to the fact the rust workspace repositories with multiple releasable crates do this automatically if you use `cargo-release` as tooling.
