From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/monado: install monado-vulkan-layers
Date: Mon, 01 Jul 2024 04:06:54 +0000
Message-ID: <301044.rc1660426259@nixpkgs.nixlore.dev>
In-Reply-To: <301044.patch.dcebda8c1535@nixpkgs.nixlore.dev>
References: <301044@nixpkgs.nixlore.dev> <301044.patch.dcebda8c1535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301044#discussion_r1660426259
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado-vulkan-layers/package.nix b/pkgs/by-name/mo/monado-vulkan-layers/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "monado";
> +    repo = "utilities/vulkan-layers";
> +    rev = "ae43cdcbd25c56e3481bbc8a0ce2bfcebba9f7c2";
> +    sha256 = "sha256-QabYVKcenW+LQ+QSjUoQOLOQAVHdjE0YXd+1WsdzNPc=";
> +  };
> +

Nit: might be worth setting

```suggestion

  strictDeps = true;

```
