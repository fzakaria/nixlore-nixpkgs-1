From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.timescaledb_toolkit: 1.16.0 -> 1.18.0
Date: Wed, 29 Nov 2023 20:01:33 +0000
Message-ID: <270909.rc1409805066@nixpkgs.nixlore.dev>
In-Reply-To: <270909.patch.fc07c6140970@nixpkgs.nixlore.dev>
References: <270909@nixpkgs.nixlore.dev> <270909.patch.fc07c6140970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270909#discussion_r1409805066
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
> @@ -1,27 +1,27 @@
> [...]
> +  version = "1.17.0";
>  
>    src = fetchFromGitHub {
>      owner = "timescale";
>      repo = "timescaledb-toolkit";
>      rev = version;
> -    sha256 = "sha256-aivGURTsm0dGaFq75qR3wIkXwsbvBiDEg+qLMcqKMj8=";
> +    sha256 = "sha256-EZ+GV8lf+ciONLifG01Y7KLCuS3dZ2IQ6aizJLNk5Vo=";

```suggestion
    hash = "sha256-EZ+GV8lf+ciONLifG01Y7KLCuS3dZ2IQ6aizJLNk5Vo=";
```
