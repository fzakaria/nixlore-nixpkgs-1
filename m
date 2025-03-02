From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sun, 02 Mar 2025 19:48:57 +0000
Message-ID: <381224.rc1976701771@nixpkgs.nixlore.dev>
In-Reply-To: <381224.rc1976255876@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.rc1976255876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1976701771
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-debian/deb-closure-amd64.nix b/pkgs/by-name/li/libguestfs-appliance-debian/deb-closure-amd64.nix
> @@ -0,0 +1,2548 @@
> [...]
> +    })
> +
> +    (fetchurl {
> +      url = "https://snapshot.debian.org/archive/debian/20250227T210548Z/pool/main/g/glibc/libc6_2.40-7_amd64.deb";
> +      sha256 = "5072445cef9e11283bd5aa9ceb3debdc737baf0c93ae77949096ae6fc47a2c96";
> +    })
> +
> +  ]

This comes from a perl script in vmTools. I don't know any perl, should I try to fix it anyway?
