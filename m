From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemctl-tui: init at 0.2.2
Date: Mon, 23 Oct 2023 02:50:07 +0000
Message-ID: <262822.rc1368075216@nixpkgs.nixlore.dev>
In-Reply-To: <262822.r1691638111@nixpkgs.nixlore.dev>
References: <262822@nixpkgs.nixlore.dev> <262822.r1691638111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262822#discussion_r1368075216
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13671,6 +13671,8 @@ with pkgs;
>  
>    systembus-notify = callPackage ../applications/misc/systembus-notify { };
>  
> +  systemctl-tui = callPackage ../applications/misc/systemctl-tui { };

Please use `pkgs/by-name` and remove this line
