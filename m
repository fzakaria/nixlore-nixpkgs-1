From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pydy: drop nose dependency
Date: Thu, 22 Aug 2024 14:29:56 +0000
Message-ID: <336241.rc1727172327@nixpkgs.nixlore.dev>
In-Reply-To: <336241.patch.ad79eb47c279@nixpkgs.nixlore.dev>
References: <336241@nixpkgs.nixlore.dev> <336241.patch.ad79eb47c279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336241#discussion_r1727172327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydy/default.nix b/pkgs/development/python-modules/pydy/default.nix
> @@ -6,47 +6,47 @@
> [...]
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/pydy/pydy/commit/49c80cfeb2be55c1eac1f2ac552c678b4154f473.patch?full_index=1";
> +      hash = "sha256-hIuJL884gEYU80el5hXCgR+I7DaghNNxebfsHDhMy04=";
> +    })
> +  ];
> +

```suggestion

  build-system = [ setuptools ];

```
