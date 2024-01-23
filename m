From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune3d: init at 1.0.0
Date: Tue, 23 Jan 2024 12:14:13 +0000
Message-ID: <276931.rc1463182803@nixpkgs.nixlore.dev>
In-Reply-To: <276931.patch.85fe7c5226ca@nixpkgs.nixlore.dev>
References: <276931@nixpkgs.nixlore.dev> <276931.patch.85fe7c5226ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276931#discussion_r1463182803
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dune3d/package.nix b/pkgs/by-name/du/dune3d/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    libuuid
> +    opencascade-occt
> +    (python3.withPackages (pp: [
> +      pp.pygobject3
> +    ]))
> +  ];
> +
> +  CASROOT = opencascade-occt;

```suggestion
  env.CASROOT = opencascade-occt;
```
