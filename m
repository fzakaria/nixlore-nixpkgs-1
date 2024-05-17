From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.menhirLib: 20230608 -> 20231231
Date: Fri, 17 May 2024 08:16:55 +0000
Message-ID: <290480.rc1604534725@nixpkgs.nixlore.dev>
In-Reply-To: <290480.patch.e8ee3b0a9b51@nixpkgs.nixlore.dev>
References: <290480@nixpkgs.nixlore.dev> <290480.patch.e8ee3b0a9b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290480#discussion_r1604534725
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
> @@ -2,14 +2,14 @@
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.inria.fr";
>      owner = "fpottier";
>      repo = "menhir";
>      rev = version;
> -    sha256 = "sha256-dUPoIUVr3gqvE5bniyQh/b37tNfRsZN8X3e99GFkyLY=";
> +    sha256 = "sha256-veB0ORHp6jdRwCyDDAfc7a7ov8sOeHUmiELdOFf/QYk=";

```suggestion
    hash = "sha256-veB0ORHp6jdRwCyDDAfc7a7ov8sOeHUmiELdOFf/QYk=";
```
