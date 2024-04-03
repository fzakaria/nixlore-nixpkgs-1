From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config.nix: add `agdaPackages`
Date: Wed, 03 Apr 2024 20:05:34 +0000
Message-ID: <301328.rc1550386839@nixpkgs.nixlore.dev>
In-Reply-To: <301328.patch.bd5839cd1e19@nixpkgs.nixlore.dev>
References: <301328@nixpkgs.nixlore.dev> <301328.patch.bd5839cd1e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301328#discussion_r1550386839
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -13,6 +13,7 @@
>        fusePackages
>        gns3Packages
>        haskellPackages
> +      agdaPackages

Consider sorting this expression?
