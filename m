From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: add freecad-wayland to fix native wayland
Date: Fri, 12 Jan 2024 10:50:08 +0000
Message-ID: <270176.rc1450233441@nixpkgs.nixlore.dev>
In-Reply-To: <270176.rc1449495480@nixpkgs.nixlore.dev>
References: <270176@nixpkgs.nixlore.dev> <270176.rc1449495480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270176#discussion_r1450233441
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31967,6 +31967,8 @@ with pkgs;
>        shiboken2;
>    };
>  
> +  freecad-wayland = pkgs.freecad.override { withWayland = true; };

ah yes, of course...
