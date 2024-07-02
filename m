From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: 1.1.4 -> 1.1.10
Date: Tue, 02 Jul 2024 13:19:42 +0000
Message-ID: <289256.rc1662504069@nixpkgs.nixlore.dev>
In-Reply-To: <289256.patch.631add00abcf@nixpkgs.nixlore.dev>
References: <289256@nixpkgs.nixlore.dev> <289256.patch.631add00abcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289256#discussion_r1662504069
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
> @@ -3,24 +3,24 @@
> [...]
> -    extension = "zip";
> +    hash = "sha256-ozKJPj73zreXCrS9fIRLy0vWigUcpRMTVm+YCNdBHy0=";
>    };
>  
> +  # Should be in buildInputs, but was found by its executables
>    nativeBuildInputs = [ libmysqlclient ];
>  
> +  dependencies = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
