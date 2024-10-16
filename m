From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Wed, 16 Oct 2024 16:01:10 +0000
Message-ID: <345954.rc1803402850@nixpkgs.nixlore.dev>
In-Reply-To: <345954.rc1789304485@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev> <345954.rc1789304485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#discussion_r1803402850
X-GitHub-Login: GaetanLepage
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

> The current version would be "If not null, move the default configuration files to `"$etc/etc"` and look for the configuration directory at `externalEtc`. Otherwise, the program will look for the configuration files under `$out/etc`."

I updated the comment.
