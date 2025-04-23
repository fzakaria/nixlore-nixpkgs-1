From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: fix aliases
Date: Wed, 23 Apr 2025 15:13:39 +0000
Message-ID: <401126.rc2056289146@nixpkgs.nixlore.dev>
In-Reply-To: <401126.patch.358fb704bac4@nixpkgs.nixlore.dev>
References: <401126@nixpkgs.nixlore.dev> <401126.patch.358fb704bac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401126#discussion_r2056289146
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1287,8 +1287,6 @@ mapAliases {
>  
>    nixosTest = testers.nixosTest; # Added 2022-05-05
>    nmap-unfree = throw "'nmap-unfree' has been renamed to/replaced by 'nmap'"; # Converted to throw 2024-10-17
> -  nodejs-18_x = nodejs_18; # Added 2022-11-06
> -  nodejs-slim-18_x = nodejs-slim_18; # Added 2022-11-06

Since those were not `throw` already, you also need to restore those aliases.
