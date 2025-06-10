From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfx: init at 0.27.0
Date: Tue, 10 Jun 2025 15:44:42 +0000
Message-ID: <415275.rc2138247503@nixpkgs.nixlore.dev>
In-Reply-To: <415275.patch.29d95e69b7f2@nixpkgs.nixlore.dev>
References: <415275@nixpkgs.nixlore.dev> <415275.patch.29d95e69b7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415275#discussion_r2138247503
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfx/package.nix b/pkgs/by-name/df/dfx/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cmake,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "dfx";
> +  version = "0.27.0";
> +
> +  src = fetchFromGitHub {

Sure there's no crate so `fetchCrate` can be used? Would make the package selection easier too.
