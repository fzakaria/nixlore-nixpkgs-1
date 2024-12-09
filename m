From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Mon, 09 Dec 2024 18:20:24 +0000
Message-ID: <351002.rc1876473133@nixpkgs.nixlore.dev>
In-Reply-To: <351002.rc1874346780@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev> <351002.rc1874346780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#discussion_r1876473133
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -92,6 +99,46 @@ in
>            as there's no gain from keeping them in RAM.
>          '';
>        };
> +
> +      use-optimal-sysctls = lib.mkOption {

That sounds OK, unless anyone has better ideas.
