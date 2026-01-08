From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-sn76489: init at 1.1.0
Date: Thu, 08 Jan 2026 20:40:28 +0000
Message-ID: <376530.rc2673827043@nixpkgs.nixlore.dev>
In-Reply-To: <376530.patch.2716d54694d4@nixpkgs.nixlore.dev>
References: <376530@nixpkgs.nixlore.dev> <376530.patch.2716d54694d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376530#discussion_r2673827043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +    owner = "FigBug";
> +    repo = "SN76489";
> +    tag = "v${version}";
> +    hash = "sha256-m+bmS2ZTA4yH1+UTow+wMYugx/VloPCHEQJp1P6pxvc=";
> +    fetchSubmodules = true;
> +    preFetch = ''
> +      # can't clone using ssh
> +      # https://github.com/jg-rp/python-jsonpath/pull/122

How is that PR relevant to this project? Is it a peer dep of some submodule here https://github.com/FigBug/SN76489/blob/master/.gitmodules ?
