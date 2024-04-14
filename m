From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiasl: init at 1.1.67
Date: Sun, 14 Apr 2024 00:55:51 +0000
Message-ID: <302104.rc1564354554@nixpkgs.nixlore.dev>
In-Reply-To: <302104.rc1563954584@nixpkgs.nixlore.dev>
References: <302104@nixpkgs.nixlore.dev> <302104.rc1563954584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302104#discussion_r1564354554
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xiasl/package.nix b/pkgs/by-name/xi/xiasl/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      categories = [ "Development" "IDE" ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "A cross-platform DSDT & SSDT IDE";
> +    homepage = "https://github.com/ic005k/Xiasl";
> +    downloadPage = "${finalAttrs.meta.homepage}/releases";

Why this change?
