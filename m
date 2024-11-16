From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libpqxx: 7.7.5 -> 7.9.2
Date: Sat, 16 Nov 2024 15:12:05 +0000
Message-ID: <356414.rc1844995470@nixpkgs.nixlore.dev>
In-Reply-To: <356414.patch.038f8684d00b@nixpkgs.nixlore.dev>
References: <356414@nixpkgs.nixlore.dev> <356414.patch.038f8684d00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356414#discussion_r1844995470
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -1,31 +1,54 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ python3 ];
> -  buildInputs = [ postgresql ];
> +  outputs = [
> +    "dev"
> +    "out"
> +  ];

Is the order here intended? This builds the dev output by default. I find this very confusing.
