From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mricron: init at 1.0.20190902
Date: Mon, 22 Jul 2024 20:28:58 +0000
Message-ID: <301030.rc1687106035@nixpkgs.nixlore.dev>
In-Reply-To: <301030.rc1685799979@nixpkgs.nixlore.dev>
References: <301030@nixpkgs.nixlore.dev> <301030.rc1685799979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301030#discussion_r1687106035
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mricron/package.nix b/pkgs/by-name/mr/mricron/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    fontconfig
> +    gtk2
> +    glib
> +    gdk-pixbuf
> +    pango
> +    xorg.libX11
> +    zlib
> +  ];

yes, I think so. But it doesn't make sense, as there are spaces above and below. I suspect the format is now as it should be. 
If Sandro doesn't protest, I would just resolve this comment
