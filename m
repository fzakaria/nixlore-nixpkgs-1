From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: init at 0.22.1
Date: Thu, 25 Jul 2024 15:35:03 +0000
Message-ID: <316110.rc1691678837@nixpkgs.nixlore.dev>
In-Reply-To: <316110@nixpkgs.nixlore.dev>
References: <316110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316110#discussion_r1691678837
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19630,6 +19630,8 @@ with pkgs;
>  
>    spooles = callPackage ../development/libraries/science/math/spooles { };
>  
> +  spoolman-frontend = callPackage ../by-name/sp/spoolman/frontend.nix { };

Wait, this is legal?
