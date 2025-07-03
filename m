From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Midisnoop
Date: Thu, 03 Jul 2025 06:53:00 +0000
Message-ID: <421914.rc2182000319@nixpkgs.nixlore.dev>
In-Reply-To: <421914.patch.eebcaa95be02@nixpkgs.nixlore.dev>
References: <421914@nixpkgs.nixlore.dev> <421914.patch.eebcaa95be02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421914#discussion_r2182000319
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13091,6 +13091,8 @@ with pkgs;
>  
>    mixxx = qt6Packages.callPackage ../applications/audio/mixxx { };
>  
> +  midisnoop = callPackage ../applications/audio/midisnoop { };

Also do not add packages here, ONLY to `pkgs/by-name` (they are automagically detected and called), `pkgs/top-level/all-packages` is slowly getting deprecated
