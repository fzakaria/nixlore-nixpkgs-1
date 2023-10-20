From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Fri, 20 Oct 2023 08:31:45 +0000
Message-ID: <262224.rc1366653550@nixpkgs.nixlore.dev>
In-Reply-To: <262224.patch.47646a34bae8@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev> <262224.patch.47646a34bae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#discussion_r1366653550
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tsja";
> +  version = "0.5.0";
> +
> +  src = fetchTarball {
> +    url = "https://www.amris.jp/tsja/tsja-${version}.tar.xz";
> +    sha256 = "0hx4iygnqw1ay3nwrf3x2izflw4ip9i8i0yny26vivdz862m97w7";
> +  };

```suggestion
  src = fetchurl {
    url = "https://www.amris.jp/tsja/tsja-${version}.tar.xz";
    hash = "sha256-Z8iwMQwS5mjnx8D8hgHB/5rxrTehrXhBRFcSUJzUAGI=";
  };
```
