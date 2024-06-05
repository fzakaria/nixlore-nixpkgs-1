From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.hikari-cresent: init at 0.6.6, python312Packages.sigparse: init at 3.0.0
Date: Wed, 05 Jun 2024 14:59:57 +0000
Message-ID: <316323.rc1627953534@nixpkgs.nixlore.dev>
In-Reply-To: <316323.patch.a0fc47d935ed@nixpkgs.nixlore.dev>
References: <316323@nixpkgs.nixlore.dev> <316323.patch.a0fc47d935ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316323#discussion_r1627953534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari-crescent/default.nix b/pkgs/development/python-modules/hikari-crescent/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  build-system = [ poetry-core ];
> +
> +  dependencies = [
> +    hikari
> +    sigparse
> +  ];
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
