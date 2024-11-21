From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pixel-font-knife: init at 0.0.7
Date: Thu, 21 Nov 2024 09:07:58 +0000
Message-ID: <354122.rc1851634543@nixpkgs.nixlore.dev>
In-Reply-To: <354122.patch.0eb4e5bf71fe@nixpkgs.nixlore.dev>
References: <354122@nixpkgs.nixlore.dev> <354122.patch.0eb4e5bf71fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354122#discussion_r1851634543
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixel-font-knife/default.nix b/pkgs/development/python-modules/pixel-font-knife/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-NALIf8DbIPKmazF669LHsKuP0tndR0pbphrhlXt6wyA=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [
> +    pypng
> +  ];

Build fails with
```
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for pixel_font_knife-0.0.7-py3-none-any.whl
       >   - pyyaml not installed
       >   - unidata-blocks not installed
```
