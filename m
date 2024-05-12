From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xairedit: init at 1.8.1
Date: Sun, 12 May 2024 04:57:59 +0000
Message-ID: <310943.rc1597551595@nixpkgs.nixlore.dev>
In-Reply-To: <310943.patch.3e72f824c3c1@nixpkgs.nixlore.dev>
References: <310943@nixpkgs.nixlore.dev> <310943.patch.3e72f824c3c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310943#discussion_r1597551595
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35613,6 +35613,8 @@ with pkgs;
>  
>    x42-plugins = callPackage ../applications/audio/x42-plugins { };
>  
> +  xairedit = callPackage ../applications/audio/midas/xairedit.nix { };

Ideally all new top-level packages should be using the new by-name scheme — maybe you can migrate all the other ones while you're at it?
