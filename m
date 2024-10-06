From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Sun, 06 Oct 2024 23:44:09 +0000
Message-ID: <345954.rc1789304485@nixpkgs.nixlore.dev>
In-Reply-To: <345954.patch.31f260e2b7b4@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev> <345954.patch.31f260e2b7b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#discussion_r1789304485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +  libxml2,
> +  openssl,
> +  readline,
> +  scitokens-cpp,
> +  systemd,
> +  voms,
> +  zlib,
> +  # If not null, the builder will

Why do we need this? Sounds a bit odd to me
