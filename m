From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Thu, 15 Aug 2024 19:44:02 +0000
Message-ID: <334924.rc1718906415@nixpkgs.nixlore.dev>
In-Reply-To: <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1718906415
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -591,6 +591,43 @@ rec {
> [...]
> +    SSH session via tmate to the build environment, for interactive
> +    debugging
> +
> +    Example:
> +
> +    # Spawn a tmate session after the `buildPhase` of the `hello` derivation
> +    addTmateBreakpoint (pkgs.hello.overrideAttrs { buildPhase = "exit 1;"; })
> +  */

Could you move this into the manual?
See e.g. https://nixos.org/manual/nixpkgs/stable/index.html#breakpointhook, which would be good to link back and forth.
