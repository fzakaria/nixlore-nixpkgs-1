From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: drop due to upstream EOL
Date: Fri, 18 Apr 2025 10:47:34 +0000
Message-ID: <399426.rc2050479722@nixpkgs.nixlore.dev>
In-Reply-To: <399426@nixpkgs.nixlore.dev>
References: <399426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399426#discussion_r2050479722
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1253,8 +1253,6 @@ mapAliases {
>  
>    nixosTest = testers.nixosTest; # Added 2022-05-05
>    nmap-unfree = throw "'nmap-unfree' has been renamed to/replaced by 'nmap'"; # Converted to throw 2024-10-17
> -  nodejs-18_x = nodejs_18; # Added 2022-11-06
> -  nodejs-slim-18_x = nodejs-slim_18; # Added 2022-11-06

Keep those 2 alias, please add a `throw` for `nodejs_18`, `nodejs-slim_18` and `corepack_18`.
