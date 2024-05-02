From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: add `meta.mainProgram` to new-package checklist template
Date: Thu, 02 May 2024 14:18:30 +0000
Message-ID: <307587.rc1587720085@nixpkgs.nixlore.dev>
In-Reply-To: <307587.patch.51cd84ba57e5@nixpkgs.nixlore.dev>
References: <307587@nixpkgs.nixlore.dev> <307587.patch.51cd84ba57e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307587#discussion_r1587720085
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -748,6 +748,7 @@ Review process:
>    - License must match the upstream license.
>    - Platforms should be set (or the package will not get binary substitutes).
>    - Maintainers must be set. This can be the package submitter or a community member that accepts taking up maintainership of the package.
> +  - The `meta.mainProgram` must be set if applicable.

```suggestion
  - The `meta.mainProgram` must be set if a main executable exists.
```
