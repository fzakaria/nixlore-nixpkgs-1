From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] try: 0.2.0 -> 0.2.0-unstable-2025-02-25
Date: Fri, 16 May 2025 14:18:08 +0000
Message-ID: <407566.rc2093144669@nixpkgs.nixlore.dev>
In-Reply-To: <407566.patch.d058b730b751@nixpkgs.nixlore.dev>
References: <407566@nixpkgs.nixlore.dev> <407566.patch.d058b730b751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407566#discussion_r2093144669
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/try/package.nix b/pkgs/by-name/tr/try/package.nix
> @@ -1,37 +1,76 @@
> [...]
> +    gcc9
> +    pandoc
> +    attr
> +    util-linux
> +    kmod
> +    installShellFiles
> +  ];
> +  # Trigger a overlay run to load the overlayfs module, required by ./configure

You mean the kernel module has to be loaded in build time and otherwise build would fail??
