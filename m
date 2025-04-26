From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix epson-201401w to be built
Date: Sat, 26 Apr 2025 06:32:06 +0000
Message-ID: <401896.rc2061194301@nixpkgs.nixlore.dev>
In-Reply-To: <401896.rc2061111380@nixpkgs.nixlore.dev>
References: <401896@nixpkgs.nixlore.dev> <401896.rc2061111380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401896#discussion_r2061194301
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-201401w/package.nix b/pkgs/by-name/ep/epson-201401w/package.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation {
>      ];
>      sha256 = "0c60m1sd59s4sda38dc5nniwa7dh1b0kv1maajr0x9d38gqlyk3x";
>    };
> -  patches = [ ./fixbuild.patch ];
> +  # patches = [ ./fixbuild.patch ];

Thank you for the heads up! I will restructure my pull request accordingly.
