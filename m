From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-sn76489: init at 1.1.0
Date: Thu, 08 Jan 2026 20:50:01 +0000
Message-ID: <376530.rc2673855333@nixpkgs.nixlore.dev>
In-Reply-To: <376530.rc2673827043@nixpkgs.nixlore.dev>
References: <376530@nixpkgs.nixlore.dev> <376530.rc2673827043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376530#discussion_r2673855333
X-GitHub-Login: l1npengfih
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

it was left in on accident :pensive:
