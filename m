From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mpc: 0.34 -> 0.35
Date: Fri, 01 Nov 2024 01:49:44 +0000
Message-ID: <347387.rc1825342488@nixpkgs.nixlore.dev>
In-Reply-To: <347387.rc1816202718@nixpkgs.nixlore.dev>
References: <347387@nixpkgs.nixlore.dev> <347387.rc1816202718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347387#discussion_r1825342488
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -755,7 +755,8 @@ mapAliases {
>    mongodb-5_0 = throw "mongodb-5_0 has been removed, it's end of life since October 2024"; # Added 2024-10-01
>    moz-phab = mozphab; # Added 2022-08-09
>    mp3info = throw "'mp3info' has been removed due to lack of maintenance upstream. Consider using 'eartag' or 'tagger' instead"; # Added 2024-09-14
> -  mpc_cli = mpc-cli; # moved from top-level 2022-01-24
> +  mpc-cli = throw "mpc-cli has been renamed to mpc."; # Added 2024-10-14
> +  mpc_cli = throw "mpc_cli has been renamed to mpc."; # Added 2024-10-14

Done
