From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] azuredatastudio 1.44.1 > 1.47
Date: Fri, 24 Nov 2023 14:24:30 +0000
Message-ID: <269635.rc1404406810@nixpkgs.nixlore.dev>
In-Reply-To: <269635.patch.198a3b3acf3a@nixpkgs.nixlore.dev>
References: <269635@nixpkgs.nixlore.dev> <269635.patch.198a3b3acf3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269635#discussion_r1404406810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
> @@ -1,39 +1,38 @@
> [...]
> +  mesa,
> +  nspr,
> +  nss,
> +  openssl,
> +  pango,
> +  systemd,
> +  xorg,
> +  zlib,

Please revert the formatting changes
