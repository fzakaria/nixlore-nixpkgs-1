From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [bevy-cli, bevy]: init at 0-unstable-cli-v0.1.0-alpha.1
Date: Fri, 04 Jul 2025 15:18:15 +0000
Message-ID: <411755.rc2185636978@nixpkgs.nixlore.dev>
In-Reply-To: <411755.rc2184292273@nixpkgs.nixlore.dev>
References: <411755@nixpkgs.nixlore.dev> <411755.rc2184292273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411755#discussion_r2185636978
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy-cli/package.nix b/pkgs/by-name/be/bevy-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  llvmPackages,
> +  wasm-pack,
> +  binaryen,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "bevy_cli";
> +  version = "cli-v0.1.0-alpha.1";

That's incorrect. `bevy_lint` and `bevy_cli` have different repositories. How can you not understand that?
* [`bevy_cli`](https://github.com/TheBevyFlock/bevy_cli)
* [`bevy_lint`](https://github.com/MinerSebas/bevy_lint)
The two repositories are even from different people. So I don't understand how you can't see that.
