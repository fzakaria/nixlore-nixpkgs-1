From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autotrash: move to pkgs/by-name and include manpage
Date: Mon, 23 Sep 2024 14:12:14 +0000
Message-ID: <343855.rc1771525404@nixpkgs.nixlore.dev>
In-Reply-To: <343855.patch.5afc0a2d7d6b@nixpkgs.nixlore.dev>
References: <343855@nixpkgs.nixlore.dev> <343855.patch.5afc0a2d7d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343855#discussion_r1771525404
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1035,8 +1035,6 @@ self: super: with self; {
>  
>    autoslot = callPackage ../development/python-modules/autoslot { };
>  
> -  autotrash = callPackage ../development/python-modules/autotrash { };

Could you add an alias to `pkgs/top-level/python-aliases.nix`?
