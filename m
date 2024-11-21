From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: add hyper support
Date: Thu, 21 Nov 2024 07:56:54 +0000
Message-ID: <357552.rc1851531264@nixpkgs.nixlore.dev>
In-Reply-To: <357552.rc1850373634@nixpkgs.nixlore.dev>
References: <357552@nixpkgs.nixlore.dev> <357552.rc1850373634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357552#discussion_r1851531264
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhyper/package.nix b/pkgs/by-name/li/libhyper/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      "hyper_unstable_ffi"
> +    ];
> +  };
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +

Good idea!
