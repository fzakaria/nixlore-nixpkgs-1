From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Tue, 08 Oct 2024 19:00:44 +0000
Message-ID: <345954.rc1792369400@nixpkgs.nixlore.dev>
In-Reply-To: <345954.patch.31f260e2b7b4@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev> <345954.patch.31f260e2b7b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#discussion_r1792369400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +      fuse
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      systemd
> +      voms
> +    ];
> +
> +  preConfigure =

Why is that preConfigure and not postPatch?
