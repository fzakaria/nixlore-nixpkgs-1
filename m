From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photini: init at 2024.2.1
Date: Mon, 03 Jun 2024 18:59:43 +0000
Message-ID: <300749.rc1624914495@nixpkgs.nixlore.dev>
In-Reply-To: <300749.patch.946357b866c0@nixpkgs.nixlore.dev>
References: <300749@nixpkgs.nixlore.dev> <300749.patch.946357b866c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300749#discussion_r1624914495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exiv2/default.nix b/pkgs/development/python-modules/exiv2/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-DX0pg80fOSkWqrIvcye0btZGglnizzM9ZEuVEpnEJKQ=";
> +  };
> +
> +  build-system = [
> +    pkg-config
> +    setuptools
> +    toml

```suggestion
```
