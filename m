From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgbouncer: systemd support
Date: Thu, 15 Feb 2024 18:47:52 +0000
Message-ID: <285866.rc1491464644@nixpkgs.nixlore.dev>
In-Reply-To: <285866.patch.b3f483a5c221@nixpkgs.nixlore.dev>
References: <285866@nixpkgs.nixlore.dev> <285866.patch.b3f483a5c221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285866#discussion_r1491464644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/pgbouncer/default.nix b/pkgs/servers/sql/pgbouncer/default.nix
> @@ -10,8 +10,11 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ libevent openssl c-ares ];
> +  buildInputs =
> +    [ libevent openssl c-ares ]

```suggestion
  buildInputs = [ libevent openssl c-ares ]
```
