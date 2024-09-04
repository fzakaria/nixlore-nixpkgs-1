From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlens: remove package
Date: Wed, 04 Sep 2024 19:07:19 +0000
Message-ID: <339553.rc1744288613@nixpkgs.nixlore.dev>
In-Reply-To: <339553.rc1744107085@nixpkgs.nixlore.dev>
References: <339553@nixpkgs.nixlore.dev> <339553.rc1744107085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339553#discussion_r1744288613
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1132,6 +1132,7 @@ mapAliases ({
>    openjfx19 = throw "OpenJFX 19 was removed as it has reached its end of life"; # Added 2024-08-01
>    openjfx20 = throw "OpenJFX 20 was removed as it has reached its end of life"; # Added 2024-08-01
>    openjpeg_2 = openjpeg; # Added 2021-01-25
> +  openlens = lens; # Added 2024-09-04

Throw sounds safer, yeah
