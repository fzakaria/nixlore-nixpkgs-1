From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfclient: init at 2025.2
Date: Sun, 01 Jun 2025 15:03:47 +0000
Message-ID: <410846.rc2119243149@nixpkgs.nixlore.dev>
In-Reply-To: <410846.rc2119125444@nixpkgs.nixlore.dev>
References: <410846@nixpkgs.nixlore.dev> <410846.rc2119125444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410846#discussion_r2119243149
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cflib/default.nix b/pkgs/development/python-modules/cflib/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    repo = "crazyflie-lib-python";
> +    tag = version;
> +    hash = "sha256-vGqwQVD80NcFJosVAmqj66uxYNoVtAqzVhVQiuWP5yM=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ udevCheckHook ];

https://github.com/NixOS/nixpkgs/blob/bd10a42cad2a1c2b9e3570d8a10f3772f036007f/doc/hooks/udevCheckHook.section.md?plain=1#L19C3-L22C25.

Though the only example in code is, which I think came before the documentation :) https://github.com/NixOS/nixpkgs/blob/bd10a42cad2a1c2b9e3570d8a10f3772f036007f/pkgs/by-name/br/brscan5/package.nix#L47
