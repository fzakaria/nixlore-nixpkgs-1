From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Tue, 06 Feb 2024 20:48:19 +0000
Message-ID: <278526.rc1480521943@nixpkgs.nixlore.dev>
In-Reply-To: <278526.r1866290760@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.r1866290760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1480521943
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5775,6 +5775,8 @@ with pkgs;
>  
>    jellyseerr = callPackage ../servers/jellyseerr { };
>  
> +  overseerr = callPackage ../by-name/ov/overseerr { };

Please remove this line (as per the readme in pkgs/by-name), this is not necessary in this case.
