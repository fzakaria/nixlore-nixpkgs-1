From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php84Extensions.vld: 0.18.0 -> 0.18.0-unstable-2024-08-22
Date: Sun, 01 Dec 2024 11:01:00 +0000
Message-ID: <360732.rc1864824865@nixpkgs.nixlore.dev>
In-Reply-To: <360732.patch.9484135264f0@nixpkgs.nixlore.dev>
References: <360732@nixpkgs.nixlore.dev> <360732.patch.9484135264f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360732#discussion_r1864824865
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/vld/default.nix b/pkgs/development/php-packages/vld/default.nix
> @@ -4,26 +4,21 @@
> [...]
> -let
> -  version = "0.18.0";
> -in
>  buildPecl {
> -  inherit version;
> -
>    pname = "vld";
> +  version = "0-unstable-2024-08-22";

```suggestion
  version = "0.18.0-unstable-2024-08-22";
```
