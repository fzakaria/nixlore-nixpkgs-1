From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] smartgithg: 24.1.1 -> 24.1.2
Date: Tue, 04 Mar 2025 22:40:35 +0000
Message-ID: <384989.rc1980347876@nixpkgs.nixlore.dev>
In-Reply-To: <384989.patch.fdad224e14d0@nixpkgs.nixlore.dev>
References: <384989@nixpkgs.nixlore.dev> <384989.patch.fdad224e14d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384989#discussion_r1980347876
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1354,6 +1354,7 @@ mapAliases {
>    slimerjs = throw "slimerjs does not work with any version of Firefox newer than 59; upstream ended the project in 2021. <https://slimerjs.org/faq.html#end-of-development>"; # added 2025-01-06
>    slurm-llnl = slurm; # renamed July 2017
>    sm64ex-coop = throw "'sm64ex-coop' was removed as it was archived upstream. Consider migrating to 'sm64coopdx'"; # added 2024-11-23
> +  smartgithg = smargit; # renamed March 2025

```suggestion
  smartgithg = smartgit; # renamed March 2025
```
