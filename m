From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [bevy-cli, bevy]: init at 0-unstable-cli-v0.1.0-alpha.1
Date: Fri, 04 Jul 2025 15:24:13 +0000
Message-ID: <411755.rc2185655679@nixpkgs.nixlore.dev>
In-Reply-To: <411755.rc2184292273@nixpkgs.nixlore.dev>
References: <411755@nixpkgs.nixlore.dev> <411755.rc2184292273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411755#discussion_r2185655679
X-GitHub-Login: iamanaws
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

Yeah there's a package called`bevy_lint` on that repo: https://github.com/MinerSebas/bevy_lint

But bevy_cli has its own `bevy_lint`: https://github.com/TheBevyFlock/bevy_cli/tree/main/bevy_lint

That's why both of these tags exist on that repo:

[`bevy_lint` - v0.1.0](https://github.com/TheBevyFlock/bevy_cli/releases/tag/lint-v0.1.0)

[`bevy_cli` - v0.1.0-alpha.1](https://github.com/TheBevyFlock/bevy_cli/releases/tag/cli-v0.1.0-alpha.1)
