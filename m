From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 12 Jan 2025 20:24:21 +0000
Message-ID: <369283.rc1912529890@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1912529890
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rm -rf *
> +    cp -r $BUILD_DIR/cetz/${version}/* .
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/cetz-package/cetz";
> +    description = "A library for drawing stuff with Typst";
> +    license = lib.licenses.asl20;

Since each Typst package is a new package, I'd recommend adding your maintainer entry for the packages you're adding.
