From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Thu, 29 May 2025 14:06:04 +0000
Message-ID: <299542.rc2114054003@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#discussion_r2114054003
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -73,6 +74,9 @@ let
>      ];
>    };
>  
> +  # TODO (lib): Dedup with run.nix, add to lib/options.nix
> +  mkOneUp = opt: f: lib.mkOverride (opt.highestPrio - 1) (f opt.value);

(Duplicate) will add to `lib` later - separate PR as requested.
