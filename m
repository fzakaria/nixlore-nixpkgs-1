From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veroroute: init at 2.39
Date: Fri, 07 Mar 2025 13:22:02 +0000
Message-ID: <369345.rc1985052370@nixpkgs.nixlore.dev>
In-Reply-To: <369345.rc1900319561@nixpkgs.nixlore.dev>
References: <369345@nixpkgs.nixlore.dev> <369345.rc1900319561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369345#discussion_r1985052370
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16297,6 +16297,8 @@ with pkgs;
>      withGui = false;
>    };
>  
> +  veroroute = libsForQt5.callPackage ../by-name/ve/veroroute/package.nix { };

Thanks, done!
