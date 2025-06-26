From: "caguiclajmg" <caguiclajmg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_202101w: init at 1.0.2
Date: Thu, 26 Jun 2025 13:37:46 +0000
Message-ID: <420219.rc2169099106@nixpkgs.nixlore.dev>
In-Reply-To: <420219.rc2169001213@nixpkgs.nixlore.dev>
References: <420219@nixpkgs.nixlore.dev> <420219.rc2169001213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420219#discussion_r2169099106
X-GitHub-Login: caguiclajmg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-202101w/package.nix b/pkgs/by-name/ep/epson-202101w/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  file,
> +  libjpeg,
> +  cups,
> +}:
> +
> +let
> +  version = "1.0.2";
> +  filterVersion = "1.0.2";

Fixed. They can, but rarely; some of the previous Epson packages do. Easy to split if that becomes the case.
