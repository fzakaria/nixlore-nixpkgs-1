From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.earcut: init at 1.1.5
Date: Thu, 19 Sep 2024 20:18:23 +0000
Message-ID: <343101.rc1767543332@nixpkgs.nixlore.dev>
In-Reply-To: <343101.patch.4096bedc1098@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev> <343101.patch.4096bedc1098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101#discussion_r1767543332
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/earcut/default.nix b/pkgs/development/python-modules/earcut/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  meta = with lib; {
> +    description = "A pure Python port of the earcut JS triangulation library";
> +    homepage = "https://pypi.org/project/earcut/";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [
> +      teams.geospatial.members
> +      mapperfr
> +    ];

Use 

```nix
maintainers = with maintainers; teams.geospatial.members ++ [ mapperfr ];
```
Also, you should add yourself in `maintainers/maintainer-list.nix`.
