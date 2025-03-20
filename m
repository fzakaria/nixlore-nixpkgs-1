From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.177.11 -> 0.178.5
Date: Thu, 20 Mar 2025 20:24:05 +0000
Message-ID: <391630.rc2006401510@nixpkgs.nixlore.dev>
In-Reply-To: <391630.rc2006398872@nixpkgs.nixlore.dev>
References: <391630@nixpkgs.nixlore.dev> <391630.rc2006398872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391630#discussion_r2006401510
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -110,16 +110,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    };
>  
>    patches = [
> -    # Zed uses cargo-install to install cargo-about during the script execution.
> -    # We provide cargo-about ourselves and can skip this step.
> -    # Until https://github.com/zed-industries/zed/issues/19971 is fixed,
> -    # we also skip any crate for which the license cannot be determined.
> -    ./0001-generate-licenses.patch

Note that the linker patch can also be removed once staging-next has landed in master (so in ~2 weeks?)
