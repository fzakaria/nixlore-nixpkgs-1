From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Wed, 13 May 2026 20:36:35 +0000
Message-ID: <409878.rc3237292820@nixpkgs.nixlore.dev>
In-Reply-To: <409878.patch.63fd999ec40a@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.patch.63fd999ec40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3237292820
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +    platforms = lib.platforms.all;
> +  };
> +
> +  mail = callPackage ./mail.nix { inherit src version meta; };
> +  frontend = callPackage ./frontend.nix { inherit src version meta; };
> +
> +  python = python3.override {
> +    self = python3;

self = python
