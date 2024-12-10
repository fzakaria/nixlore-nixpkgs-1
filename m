From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.37
Date: Tue, 10 Dec 2024 23:26:23 +0000
Message-ID: <356035.rc1879063963@nixpkgs.nixlore.dev>
In-Reply-To: <356035.patch.e7498419da41@nixpkgs.nixlore.dev>
References: <356035@nixpkgs.nixlore.dev> <356035.patch.e7498419da41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356035#discussion_r1879063963
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minecraft-resource-pack/default.nix b/pkgs/development/python-modules/minecraft-resource-pack/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  dependencies = [
> +    pillow
> +    numpy
> +    amulet-nbt
> +    platformdirs
> +  ];
> +

```suggestion
  optional-dependencies = {
    dev = [
      black
      mypy
      pre-commit 
    ];

    docs = [
      sphinx
      sphinx-autodoc-typehints
      sphinx-rtd-theme
    ];
  };

```
