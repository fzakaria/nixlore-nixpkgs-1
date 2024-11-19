From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 16:50:01 +0000
Message-ID: <355563.rc1848716704@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.6e6dd9d26e41@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.6e6dd9d26e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848716704
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/factorio-rcon-py/default.nix b/pkgs/development/python-modules/factorio-rcon-py/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-hL/ELSrfzQFmC9QDZSxkU/a+K0dIF+IU51IG8CsVEsM=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "factorio_rcon" ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
```
This can be omitted as `buildPythonPackage` already has a default updateScript
