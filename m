From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 30 Oct 2024 19:13:59 +0000
Message-ID: <337010.rc1823241601@nixpkgs.nixlore.dev>
In-Reply-To: <337010.rc1796214723@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.rc1796214723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1823241601
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "pkuvcl";
> +    repo = "davs2";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-SUY3arrVsFecMcbpmQP0+4rtcSRfQc6pzxZDcEuMWPU=";
> +  };
> +
> +  preConfigure = ''
> +    ./version.sh

> We should fix the reproducibility issue.

Fixed in https://github.com/jopejoe1/nixpkgs/blob/efdbb5294d602ec5230ad8916709568905a4e7d9/pkgs/by-name/da/davs2/package.nix#L21-L24
