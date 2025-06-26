From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymap-drawer: init at 0.22.0
Date: Thu, 26 Jun 2025 06:19:18 +0000
Message-ID: <420068.rc2168231968@nixpkgs.nixlore.dev>
In-Reply-To: <420068.r2960770078@nixpkgs.nixlore.dev>
References: <420068@nixpkgs.nixlore.dev> <420068.r2960770078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420068#discussion_r2168231968
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1131,6 +1131,8 @@ with pkgs;
>  
>    kanata-with-cmd = kanata.override { withCmd = true; };
>  
> +  keymap-drawer = with python3.pkgs; toPythonApplication keymap-drawer;

Alternatively, you can put this into `pkgs/by-name` (yes, they do exist, example: https://github.com/NixOS/nixpkgs/blob/fcde5a91e4d851e949c616eaf5c1e74c327f2f50/pkgs/by-name/zp/zpp/package.nix)
