From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix.tests.compareEval
Date: Tue, 16 Apr 2024 11:58:34 +0000
Message-ID: <304332.rc1567233324@nixpkgs.nixlore.dev>
In-Reply-To: <304332.rc1567213489@nixpkgs.nixlore.dev>
References: <304332@nixpkgs.nixlore.dev> <304332.rc1567213489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304332#discussion_r1567233324
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/tests/compareEval.nix b/pkgs/tools/package-management/nix/tests/compareEval.nix
> @@ -0,0 +1,131 @@
> [...]
> +    "nixos-install-tools" = "KNOWN-UNREPRODUCIBLE";
> +    # same options.json
> +    "tests.nixos-functions.nixos-test" = "KNOWN-UNREPRODUCIBLE";
> +  };
> +
> +  evalAllAttributes = nix: mask: import ../../../../test/eval/all-attributes.nix { inherit pkgs nix mask; };
> +
> +  referenceNix = nixVersions.nix_2_13.overrideAttrs (o: {

Can you write down the rationale in a comment above regarding this? Thanks!
