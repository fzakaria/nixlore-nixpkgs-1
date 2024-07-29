From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: init at 0.22.1
Date: Mon, 29 Jul 2024 21:16:31 +0000
Message-ID: <316110.rc1695974562@nixpkgs.nixlore.dev>
In-Reply-To: <316110.rc1691678837@nixpkgs.nixlore.dev>
References: <316110@nixpkgs.nixlore.dev> <316110.rc1691678837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316110#discussion_r1695974562
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19630,6 +19630,8 @@ with pkgs;
>  
>    spooles = callPackage ../development/libraries/science/math/spooles { };
>  
> +  spoolman-frontend = callPackage ../by-name/sp/spoolman/frontend.nix { };

If I remember correctly, I took that from other existing packages.
