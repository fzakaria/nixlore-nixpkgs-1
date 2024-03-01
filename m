From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duden: 0.18.0 -> 0.19.1
Date: Fri, 01 Mar 2024 20:04:40 +0000
Message-ID: <292193.rc1509476096@nixpkgs.nixlore.dev>
In-Reply-To: <292193.patch.36da5a3900fb@nixpkgs.nixlore.dev>
References: <292193@nixpkgs.nixlore.dev> <292193.patch.36da5a3900fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292193#discussion_r1509476096
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duden/default.nix b/pkgs/development/python-modules/duden/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    ];
> +
> +    pythonImportsCheck = [ "duden" ];
> +
> +    meta = {
> +      homepage = "https://github.com/radomirbosak/duden";
> +      changelog = "https://github.com/radomirbosak/duden/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +      description = "CLI for http://duden.de dictionary written in Python";

```suggestion
      description = "CLI for https://duden.de dictionary written in Python";
```
