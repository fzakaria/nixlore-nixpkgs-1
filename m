From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 13 Jan 2025 12:17:09 +0000
Message-ID: <369283.rc1913099790@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1912529890@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1912529890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1913099790
X-GitHub-Login: cherrypiejam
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

In that case adding my handle in the maintainer entry? I can do that if that's what you mean. Otherwise I am not sure who's going to maintain this besides me.
