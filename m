From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aba: 0.7.1 -> 0.8.0
Date: Sat, 02 Dec 2023 20:46:54 +0000
Message-ID: <265937.rc1412870977@nixpkgs.nixlore.dev>
In-Reply-To: <265937.patch.29d1b59b2d4a@nixpkgs.nixlore.dev>
References: <265937@nixpkgs.nixlore.dev> <265937.patch.29d1b59b2d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265937#discussion_r1412870977
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/aba/package.nix b/pkgs/by-name/ab/aba/package.nix
> @@ -16,29 +16,28 @@ rustPlatform.buildRustPackage {
> [...]
>      rev = version;
> -    hash = "sha256-Sz9I1Dw7wmoUPpTBNfbYbehfNO8FK6r/ubofx+FGb04=";
> -    domain = "sr.ht";
> +    hash = "sha256-2zVQNchL4DFh2v2/kwupJTBSmXiKqlxzUMrP9TbfCMs=";
>    };
>  
> -  cargoSha256 = "sha256-Ihoh+yp12qN74JHvJbEDoYz+eoMwPOQar+yBEy+bqb0=";
> +  cargoSha256 = "sha256-YhSzbfcEIJjKWlyYq1lK70qt4f/Z71n7hgaaZ/D/U80=";

```suggestion
  cargoHash = "sha256-YhSzbfcEIJjKWlyYq1lK70qt4f/Z71n7hgaaZ/D/U80=";
```
