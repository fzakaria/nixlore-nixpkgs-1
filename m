From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlens: remove package
Date: Wed, 04 Sep 2024 18:57:49 +0000
Message-ID: <339553.rc1744278905@nixpkgs.nixlore.dev>
In-Reply-To: <339553.rc1744107085@nixpkgs.nixlore.dev>
References: <339553@nixpkgs.nixlore.dev> <339553.rc1744107085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339553#discussion_r1744278905
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1132,6 +1132,7 @@ mapAliases ({
>    openjfx19 = throw "OpenJFX 19 was removed as it has reached its end of life"; # Added 2024-08-01
>    openjfx20 = throw "OpenJFX 20 was removed as it has reached its end of life"; # Added 2024-08-01
>    openjpeg_2 = openjpeg; # Added 2021-01-25
> +  openlens = lens; # Added 2024-09-04

Openlens was a de-bloated/modified (https://github.com/MuhammedKalkan/OpenLens/commit/69e11a872e70241c1422ec031138b3317830054e) lens until it closed it sources, I don't use it so I can't confirm it's compatible - there are no releases since >= 1 year

I can also throw and add a message to suggest checking out lens
