From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] authenticator: 4.5.0 -> 4.6.0
Date: Sat, 29 Mar 2025 22:50:46 +0000
Message-ID: <393579.rc2019994999@nixpkgs.nixlore.dev>
In-Reply-To: <393579.patch.0a1045848681@nixpkgs.nixlore.dev>
References: <393579@nixpkgs.nixlore.dev> <393579.patch.0a1045848681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393579#discussion_r2019994999
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authenticator/package.nix b/pkgs/by-name/au/authenticator/package.nix
> @@ -25,20 +25,20 @@
> [...]
> +    hash = "sha256-Kq/J/1+ROibR6NjfH/g760/CT4DZg1hIcsXQ4MHzrDc=";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoTarball {
>      inherit src;
>      name = "${pname}-${version}";
> -    hash = "sha256-XNAC1eA+11gAvMRu95huRM+YHdsrg5Sqpzb6F3Rgu5U=";
> +    hash = "sha256-SQDr4jdCZzuizYWwJ5crrunqN8O2bCUv5gIslBduAZY=";

I get a mismatch here when building. Maybe wait until 4.6.2 is merged to master, then backport that?
