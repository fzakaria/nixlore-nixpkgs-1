From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive: fix dependency bug, add docs and release notes
Date: Mon, 20 Nov 2023 03:14:07 +0000
Message-ID: <268613.rc1398623497@nixpkgs.nixlore.dev>
In-Reply-To: <268613.patch.5d6f4ec5f073@nixpkgs.nixlore.dev>
References: <268613@nixpkgs.nixlore.dev> <268613.patch.5d6f4ec5f073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268613#discussion_r1398623497
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -551,6 +551,8 @@ The module update takes care of the new config syntax and the data itself (user
>  
>  - The argument `vendorSha256` of `buildGoModule` is deprecated. Use `vendorHash` instead. ([\#259999](https://github.com/NixOS/nixpkgs/pull/259999))
>  
> +- TeX Live environments can now be built with the new `texlive.withPackages` and creating custom TeX packages has been simplified.

```suggestion
- TeX Live environments can now be built with the new `texlive.withPackages`. Procedure for creating custom TeX packages has been changed, see the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-language-texlive-custom-packages) for more details.
```
