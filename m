From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikiman: package sources
Date: Thu, 05 Jun 2025 23:13:46 +0000
Message-ID: <414346.rc2130858212@nixpkgs.nixlore.dev>
In-Reply-To: <414346.rc2130622591@nixpkgs.nixlore.dev>
References: <414346@nixpkgs.nixlore.dev> <414346.rc2130622591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414346#discussion_r2130858212
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14552,6 +14552,8 @@ with pkgs;
>      electron = electron_34;
>    };
>  
> +  wikiman-sources = wikiman.sources;

It's to make it show up on search.nixos.org mainly
