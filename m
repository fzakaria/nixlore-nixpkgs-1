From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 16:07:28 +0000
Message-ID: <345940.rc1786491256@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.98cb289a8361@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.98cb289a8361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786491256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
> @@ -0,0 +1,233 @@
> [...]
> +          # it should look like a path.
> +          check = it: lib.isString it && lib.types.path.check it;
> +        }
> +      );
> +      default = null;
> +      example = "/run/secrets/authentik";
> +      description = ''
> +        Path of a file with extra environment variables to be loaded from disk. This file is not added to the nix store, so it can be used to pass secrets to authentik. Refer to the [documentation](https://docs.goauthentik.io/docs/installation/configuration) for options.

```suggestion
        Path of a file with extra environment variables to be loaded from disk.
        This file is not added to the nix store, so it can be used to pass secrets to authentik.
        Refer to the [documentation](https://docs.goauthentik.io/docs/installation/configuration) for options.
```
