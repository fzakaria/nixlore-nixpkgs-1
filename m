From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Tue, 24 Oct 2023 23:22:47 +0000
Message-ID: <262224.rc1370929570@nixpkgs.nixlore.dev>
In-Reply-To: <262224.patch.47646a34bae8@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev> <262224.patch.47646a34bae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#discussion_r1370929570
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tsja";
> +  version = "0.5.0";
> +
> +  src = fetchurl {
> +    url = "https://www.amris.jp/tsja/tsja-${version}.tar.xz";
> +    hash = "sha256-Z8iwMQwS5mjnx8D8hgHB/5rxrTehrXhBRFcSUJzUAGI=";
> +  };

```suggestion
  src = fetchzip {
    url = "https://www.amris.jp/tsja/tsja-${version}.tar.xz";
    hash = "sha256-h59UhUG/7biN8NaDiGK6kXDqfhR9uMzt8CpwbJ+PpEM=";
  };
```
