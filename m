From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 18 May 2024 21:37:21 +0000
Message-ID: <290715.rc1605900289@nixpkgs.nixlore.dev>
In-Reply-To: <290715.patch.6fe1507ab21f@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.patch.6fe1507ab21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605900289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -105,10 +76,18 @@ in
>          };
>        };
>  
> +      pnpmDeps = pnpm_8.fetchDeps {
> +        inherit (finalAttrs) pname version src;
> +        sourceRoot = "${finalAttrs.src.name}/gephgui-wry/gephgui";
> +

```suggestion
```
