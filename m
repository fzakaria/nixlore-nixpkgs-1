From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Sun, 23 Nov 2025 20:05:21 +0000
Message-ID: <345652.rc2554293085@nixpkgs.nixlore.dev>
In-Reply-To: <345652.patch.fd8063113788@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev> <345652.patch.fd8063113788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r2554293085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omada-software-controller/package.nix b/pkgs/by-name/om/omada-software-controller/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  common-updater-scripts,
> +  pup,
> +  gnugrep,
> +  gnused,
> +  # Pin to supported OpenJDK version 17 to avoid unsupported dependency upgrades
> +  jdk ? openjdk17,
> +  # Pin to supported (with Omada version 5.14.20) MongoDB 7 to avoid unsupported dependency upgrades
> +  mongodb ? mongodb-7_0,

Can we use the community edition?
