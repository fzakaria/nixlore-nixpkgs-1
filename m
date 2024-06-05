From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox-reorder-rack: init at 1.0.0
Date: Wed, 05 Jun 2024 15:00:26 +0000
Message-ID: <311657.rc1627954303@nixpkgs.nixlore.dev>
In-Reply-To: <311657.patch.ce84d1e7a74c@nixpkgs.nixlore.dev>
References: <311657@nixpkgs.nixlore.dev> <311657.patch.ce84d1e7a74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311657#discussion_r1627954303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-reorder-rack/default.nix b/pkgs/development/python-modules/netbox-reorder-rack/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "netbox-reorder-rack";
> +    rev = "v${version}";
> +    hash = "sha256-UbTq3DHxSczDxQIUyAHCVJG3SZdqgyS9ULNvuDKQvEY=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
