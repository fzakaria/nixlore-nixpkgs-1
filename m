From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: add hyper support
Date: Wed, 20 Nov 2024 14:02:43 +0000
Message-ID: <357552.rc1850373634@nixpkgs.nixlore.dev>
In-Reply-To: <357552.patch.97a7d87cdeea@nixpkgs.nixlore.dev>
References: <357552@nixpkgs.nixlore.dev> <357552.patch.97a7d87cdeea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357552#discussion_r1850373634
X-GitHub-Login: milibopp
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

You could test curl compiled against hyper here as a `passthru.test`.
