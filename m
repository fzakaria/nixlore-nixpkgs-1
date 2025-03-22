From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad{,-unwrapped,-data}: move to by-name
Date: Sat, 22 Mar 2025 09:55:24 +0000
Message-ID: <392048.rc2008737407@nixpkgs.nixlore.dev>
In-Reply-To: <392048.patch.0ff15f600525@nixpkgs.nixlore.dev>
References: <392048@nixpkgs.nixlore.dev> <392048.patch.0ff15f600525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392048#discussion_r2008737407
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroad-unwrapped/package.nix b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
> @@ -4,7 +4,7 @@
>    perl,
>    fetchurl,
>    python3,
> -  fmt,
> +  fmt_9,

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults

such overrides is preferred to keep in all-packages.nix
