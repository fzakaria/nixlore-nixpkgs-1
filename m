From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.webhelpers: drop
Date: Sat, 27 Jul 2024 13:49:52 +0000
Message-ID: <330399.rc1693961251@nixpkgs.nixlore.dev>
In-Reply-To: <330399.patch.307d15d1a306@nixpkgs.nixlore.dev>
References: <330399@nixpkgs.nixlore.dev> <330399.patch.307d15d1a306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330399#discussion_r1693961251
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -605,6 +605,7 @@ mapAliases ({
>    WazeRouteCalculator = wazeroutecalculator; # added 2021-09-29
>    weakrefmethod = throw "weakrefmethod was removed since it's not needed in Python >= 3.4"; # added 2022-12-01
>    webapp2 = throw "webapp2 is unmaintained since 2012"; # added 2022-05-29
> +  webhelpers = throw "webhelpers had been removed because it is unmaintained and upstream is gone"; # added 2024-07-27

Nit:
```suggestion
  webhelpers = throw "webhelpers has been removed because it is unmaintained and upstream is gone"; # added 2024-07-27
```
