From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php84Extensions.decimal: init at 1.5.0
Date: Mon, 03 Feb 2025 15:53:44 +0000
Message-ID: <378564.rc1939626292@nixpkgs.nixlore.dev>
In-Reply-To: <378564.patch.36131981408c@nixpkgs.nixlore.dev>
References: <378564@nixpkgs.nixlore.dev> <378564.patch.36131981408c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378564#discussion_r1939626292
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/decimal/default.nix b/pkgs/development/php-packages/decimal/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +let
> +  version = "1.5.0";
> +in
> +buildPecl {
> +  pname = "decimal";
> +
> +  version = version;
> +  sha256 = "it8w8hOLYwtCZoDYhaP5k5TD/pQLtj37K2lSESF80ok=";

In new packages, we prefer

```suggestion
  hash = "sha256-it8w8hOLYwtCZoDYhaP5k5TD/pQLtj37K2lSESF80ok=";
```
