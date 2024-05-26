From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.15.1 -> 0.17.0
Date: Sun, 26 May 2024 08:17:09 +0000
Message-ID: <314728.rc1615123733@nixpkgs.nixlore.dev>
In-Reply-To: <314728.patch.afc31073a3bb@nixpkgs.nixlore.dev>
References: <314728@nixpkgs.nixlore.dev> <314728.patch.afc31073a3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314728#discussion_r1615123733
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/package.nix b/pkgs/by-name/xo/xonsh/package.nix
> @@ -1,23 +1,119 @@
> [...]
> +      wrapper = callPackage ./wrapper.nix { };
> +      updateScript = gitUpdater { };
> +    };
> +
> +    meta = {
> +      homepage = "https://xon.sh/";
> +      description = "A Python-ish, BASHwards-compatible shell";
> +      changelog = "https://github.com/xonsh/xonsh/raw/${argset.version}/CHANGELOG.rst";

This will fail considering the version isn't an actual version that exists upstream.
