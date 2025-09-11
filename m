From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Thu, 11 Sep 2025 18:48:13 +0000
Message-ID: <396595.rc2342049626@nixpkgs.nixlore.dev>
In-Reply-To: <396595.patch.a3c9221d642d@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev> <396595.patch.a3c9221d642d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#discussion_r2342049626
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -417,6 +420,7 @@ in
>            '';
>          }
>        ];
> +

stray newline
