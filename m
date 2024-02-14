From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Wed, 14 Feb 2024 00:18:57 +0000
Message-ID: <286522.rc1488745356@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1486672960@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1486672960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1488745356
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kio-extras/default.nix b/pkgs/kde/gear/kio-extras/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  libtirpc,
> +  openexr,
> +  taglib,
> +  shared-mime-info,
> +  libappimage,
> +}:
> +mkKdeDerivation {
> +  pname = "kio-extras";

Thank you, working fine now
