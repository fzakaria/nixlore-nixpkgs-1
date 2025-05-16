From: "ezrizhu" <ezrizhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] try: 0.2.0 -> 0.2.0-unstable-2025-02-25
Date: Fri, 16 May 2025 18:51:06 +0000
Message-ID: <407566.rc2093534744@nixpkgs.nixlore.dev>
In-Reply-To: <407566.rc2093144669@nixpkgs.nixlore.dev>
References: <407566@nixpkgs.nixlore.dev> <407566.rc2093144669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407566#discussion_r2093534744
X-GitHub-Login: ezrizhu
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

yes, ./configure checks for overlayfs in lsmod
