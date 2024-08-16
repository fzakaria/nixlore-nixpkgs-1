From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon-rs: 0.6.3 -> 0.6.5
Date: Fri, 16 Aug 2024 08:27:01 +0000
Message-ID: <332488.rc1719530247@nixpkgs.nixlore.dev>
In-Reply-To: <332488.patch.a6a81f22fbc8@nixpkgs.nixlore.dev>
References: <332488@nixpkgs.nixlore.dev> <332488.patch.a6a81f22fbc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332488#discussion_r1719530247
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/conmon-rs/default.nix b/pkgs/applications/virtualization/conmon-rs/default.nix
> @@ -7,19 +7,19 @@
> [...]
> +    hash = "sha256-qb7n6AcRkv/nF0BQbPgdFqaklfJeC+PRzMh6EIykobY=";
>    };
>  
>    nativeBuildInputs = [ capnproto protobuf ];
>    doCheck = false;
>  
> -  cargoHash = "sha256-4VOse+y0EO9IORyeAO/j1t6ssQARJp7lK21TUJVuH78=";
> +  cargoVendorDir = ".cargo-vendor";

TIL! :)
