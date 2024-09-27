From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cups browsed 2.x
Date: Fri, 27 Sep 2024 10:01:07 +0000
Message-ID: <338374.rc1778363329@nixpkgs.nixlore.dev>
In-Reply-To: <338374.patch.00002c5d7393@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev> <338374.patch.00002c5d7393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374#discussion_r1778363329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libppd/package.nix b/pkgs/by-name/li/libppd/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    "--localstatedir=/var"
> +    "--sysconfdir=/etc"
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +  ];

```suggestion
  ];

```
