From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Mon, 01 Jul 2024 16:56:19 +0000
Message-ID: <323696.rc1661320206@nixpkgs.nixlore.dev>
In-Reply-To: <323696.rc1660598676@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.rc1660598676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1661320206
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21553,6 +21553,14 @@ with pkgs;
> [...]
> +  liana = callPackage ../by-name/li/liana {
> +    withGui = true;
> +  };
> +
> +  lianad = callPackage ../by-name/li/liana {
> +    withGui = false;
> +  };
> +

You can see a similar setup for `lshw-gui` and `lshw`(pkgs/by-name/ls/lshw/package.nix) (just inverted bools)
