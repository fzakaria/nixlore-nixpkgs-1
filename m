From: "wgordon17" <wgordon17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jinja2-git-dir: init at 0.5.0
Date: Tue, 13 May 2025 14:43:19 +0000
Message-ID: <406748.rc2087011180@nixpkgs.nixlore.dev>
In-Reply-To: <406748.rc2086957076@nixpkgs.nixlore.dev>
References: <406748@nixpkgs.nixlore.dev> <406748.rc2086957076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406748#discussion_r2087011180
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -53,8 +53,7 @@
>     More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
>  
>     When editing this file:
> -    * keep the list alphabetically sorted, check with:
> -        nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix
> +    * keep the list alphabetically sorted

The script doesn't exist anymore (https://github.com/NixOS/nixpkgs/tree/master/maintainers/scripts), so I figured I'd remove this reference.
