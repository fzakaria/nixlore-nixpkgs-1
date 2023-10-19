From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat(python-modules): mkdocs-monorepo-plugin init at 1.0.5
Date: Thu, 19 Oct 2023 00:35:30 +0000
Message-ID: <261899.rc1364740642@nixpkgs.nixlore.dev>
In-Reply-To: <261899.patch.f87771c84c9b@nixpkgs.nixlore.dev>
References: <261899@nixpkgs.nixlore.dev> <261899.patch.f87771c84c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261899#discussion_r1364740642
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-monorepo-plugin/default.nix b/pkgs/development/python-modules/mkdocs-monorepo-plugin/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdocs
> +    pymdown-extensions
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Build multiple documentation folders in a single Mkdocs.";

```suggestion
    description = "Build multiple documentation folders in a single Mkdocs";
```
