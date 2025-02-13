From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Snort: init at 3.6.3.0
Date: Thu, 13 Feb 2025 11:03:45 +0000
Message-ID: <381363.rc1954294460@nixpkgs.nixlore.dev>
In-Reply-To: <381363.rc1954281451@nixpkgs.nixlore.dev>
References: <381363@nixpkgs.nixlore.dev> <381363.rc1954281451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381363#discussion_r1954294460
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snort2/package.nix b/pkgs/by-name/sn/snort2/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    daq
> +    zlib
> +    flex
> +    bison
> +    libtirpc
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" ];

This package is just renamed from snort -> snort2. The whole of snort 2 will be removed after the 25.05 release as per comment https://github.com/NixOS/nixpkgs/pull/381363#issuecomment-2653483597.

a TODO has been added to the code also
