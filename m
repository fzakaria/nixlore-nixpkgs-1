From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 03 Jan 2025 18:29:42 +0000
Message-ID: <369283.rc1902056677@nixpkgs.nixlore.dev>
In-Reply-To: <369283.r2529521597@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.r2529521597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1902056677
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,47 @@
> [...]
> +  preInstall = ''
> +    rm -rf *
> +    cp -r $BUILD_DIR/cetz/0.2.2/* .
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cetz-package/cetz";
> +    description = "CeTZ: ein Typst Zeichenpaket - A library for drawing stuff with Typst.";

```suggestion
    description = "Library for drawing stuff with Typst";
```
Take a look at the [guidelines for `meta.description`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description).
