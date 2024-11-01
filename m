From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-svg2pdfconverter: init at 1.3.0
Date: Fri, 01 Nov 2024 10:45:32 +0000
Message-ID: <319013.rc1825689556@nixpkgs.nixlore.dev>
In-Reply-To: <319013.patch.f8b11e8a9048@nixpkgs.nixlore.dev>
References: <319013@nixpkgs.nixlore.dev> <319013.patch.f8b11e8a9048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319013#discussion_r1825689556
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-svg2pdfconverter/default.nix b/pkgs/development/python-modules/sphinxcontrib-svg2pdfconverter/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  dependencies =
> +    [ sphinx ]
> +    ++ lib.optional withCairosvg cairosvg
> +    ++ lib.optional withInkscape inkscape
> +    ++ lib.optional withLibrsvg librsvg;
> +
> +  doCheck = false;

```suggestion
  doCheck = false; # no tests
```
