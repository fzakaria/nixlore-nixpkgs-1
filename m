From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Mon, 28 Jul 2025 17:22:41 +0000
Message-ID: <420888.rc2237356630@nixpkgs.nixlore.dev>
In-Reply-To: <420888.rc2236142986@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev> <420888.rc2236142986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#discussion_r2237356630
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      zlib
> +      bsd2
> +      gpl2Plus
> +      bsd3
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [ normalcea ];
> +    platforms = [ "aarch64-linux" ];

Change applied.
