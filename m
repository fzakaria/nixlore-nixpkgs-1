From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Thu, 14 Nov 2024 02:55:21 +0000
Message-ID: <355116.rc1841493849@nixpkgs.nixlore.dev>
In-Reply-To: <355116.rc1837104371@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.rc1837104371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1841493849
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/slicer3d/default.nix b/pkgs/applications/science/biology/slicer3d/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    cups
> +    unixODBC
> +    libxcrypt-legacy
> +    old_hwloc
> +    nss
> +    nspr
> +  ];
> +  autoPatchelfIgnoreMissingDeps = [ "libhwloc.so.5" ];

I guess it's concerning that hwloc is not linked - have you used much functionality of slicer? It doesn't crash as a result of this?
