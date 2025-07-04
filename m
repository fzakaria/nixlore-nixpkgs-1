From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [bevy-cli, bevy]: init at 0-unstable-cli-v0.1.0-alpha.1
Date: Fri, 04 Jul 2025 15:39:19 +0000
Message-ID: <411755.rc2185674849@nixpkgs.nixlore.dev>
In-Reply-To: <411755.rc2184292273@nixpkgs.nixlore.dev>
References: <411755@nixpkgs.nixlore.dev> <411755.rc2184292273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411755#discussion_r2185674849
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

So, to conclude. Unless there is a compelling reason to do otherwise, I stand by my decision. Based on the statements on the repository page of `bevy_cli`, I am certain that whichever of these tags is used, the same programme will be built in different versions. The linter is not standalone, but is simply included with the cli tool, or rather, the additional functions are simply added. The `0.1.0` is not functional but relative, as it refers to different development states. This is not sufficient to achieve uniqueness. It must be clear that we are now referring to a tag that directly includes all features of `bevy_cli`, including the features for creating game foundations, and your suggestion simply cannot do that. This means it is not sufficient. I am giving you the opportunity to submit a significantly better suggestion for the version designation. Otherwise, the discussion is over for me at this point.
