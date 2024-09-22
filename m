From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: add upgrade guide for bumping nix versions
Date: Sun, 22 Sep 2024 15:31:36 +0000
Message-ID: <343731.rc1770579469@nixpkgs.nixlore.dev>
In-Reply-To: <343731.patch.e36ab64536f2@nixpkgs.nixlore.dev>
References: <343731@nixpkgs.nixlore.dev> <343731.patch.e36ab64536f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343731#discussion_r1770579469
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/README.md b/pkgs/tools/package-management/nix/README.md
> @@ -0,0 +1,34 @@
> [...]
> +And to build all important NixOS tests, run:
> +
> +```
> +# Replace $version with the actual Nix version
> +nix-build nixVersions.nix_$version.tests
> +```
> +
> +Be sure to also update the `nix-fallback-paths`:

I think fallback-paths is supposed to point to outputs of `stable`, or at least that's what I tried to put in code with `addFallbackPathsCheck`, so this should probably move to the next section.
