From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mkdocs-awesome-nav: 2.10.1 -> 3.0.0
Date: Fri, 14 Mar 2025 12:15:47 +0000
Message-ID: <389086.rc1995448310@nixpkgs.nixlore.dev>
In-Reply-To: <389086.patch.7458f2a26bac@nixpkgs.nixlore.dev>
References: <389086@nixpkgs.nixlore.dev> <389086.patch.7458f2a26bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389086#discussion_r1995448310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    natsort
> +    pydantic
> +  ];
> +
> +  nativeBuildInputs = [ flit-core ];
> +
> +  nativeCheckInputs = [
> +    git

We can use gitMinimal to reduce dependencies
