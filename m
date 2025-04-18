From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Fri, 18 Apr 2025 00:42:09 +0000
Message-ID: <398813.rc2049796377@nixpkgs.nixlore.dev>
In-Reply-To: <398813.rc2048048360@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.rc2048048360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2049796377
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph5/default.nix b/pkgs/applications/networking/geph5/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libxkbcommon
> +    openssl
> +    jemalloc
> +    sqlite
> +    vulkan-loader
> +    wayland
> +  ];
> +

> substitute in the shell script, not the binary, in your case.

Thanks for the clarification, I understand now.
