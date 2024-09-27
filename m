From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cups browsed 2.x
Date: Fri, 27 Sep 2024 09:56:29 +0000
Message-ID: <338374.rc1778356648@nixpkgs.nixlore.dev>
In-Reply-To: <338374.patch.09cfe983c20a@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev> <338374.patch.09cfe983c20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374#discussion_r1778356648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcupsfilters/package.nix b/pkgs/by-name/li/libcupsfilters/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +      # execvpe is a GNU extension
> +      ./libcupsfilters-darwin-execvpe.patch
> +    ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +  ];

```suggestion
  ];

```
