From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client,attic-server: 0-unstable-2024-02-08 -> 0-unstable-2024-08-01
Date: Tue, 13 Aug 2024 11:00:12 +0000
Message-ID: <334348.rc1715097786@nixpkgs.nixlore.dev>
In-Reply-To: <334348.patch.0973b3826691@nixpkgs.nixlore.dev>
References: <334348@nixpkgs.nixlore.dev> <334348.patch.0973b3826691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334348#discussion_r1715097786
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
> @@ -11,13 +11,13 @@
>  }:
>  rustPlatform.buildRustPackage {
>    pname = "attic";
> -  version = "0.1.0";
> +  version = "0-unstable-2024-08-01";

Why the `0-` prefix?
Anyway in the upstream derivation the `version` is `0.1.0`, and also in all the `Cargo.toml`s it says `0.1.0`. Consequently also `attic --version` reports `0.1.0`.

[Here](https://github.com/NixOS/nixpkgs/pull/274481#issuecomment-1994062002) my message about it.

Said this, I was expecting a release soon when I did that change, so probably renaming to `unstable-<date>` makes more sense now.
