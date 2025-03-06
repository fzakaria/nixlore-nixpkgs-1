From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] interactive-html-bom: init at 9.2.0
Date: Thu, 06 Mar 2025 18:33:28 +0000
Message-ID: <387628.rc1983868710@nixpkgs.nixlore.dev>
In-Reply-To: <387628.rc1983850111@nixpkgs.nixlore.dev>
References: <387628@nixpkgs.nixlore.dev> <387628.rc1983850111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387628#discussion_r1983868710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  build-system = [ python3Packages.hatchling ];
> +
> +  dependencies = [
> +    python3Packages.jsonschema
> +    python3Packages.wxpython
> +    kicad-small
> +  ];
> +

I don't think the project has tests, so we should set doCheck = false
