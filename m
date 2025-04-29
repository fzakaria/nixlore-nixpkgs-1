From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{exchange-calendars,pyluach}: init
Date: Tue, 29 Apr 2025 22:38:12 +0000
Message-ID: <387403.rc2067520881@nixpkgs.nixlore.dev>
In-Reply-To: <387403.patch.f521f813b4b9@nixpkgs.nixlore.dev>
References: <387403@nixpkgs.nixlore.dev> <387403.patch.f521f813b4b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387403#discussion_r2067520881
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11173,6 +11175,8 @@ self: super: with self; {
>  
>    pkuseg = callPackage ../development/python-modules/pkuseg { };
>  
> +  pyluach = callPackage ../development/python-modules/pyluach { };
> +
>    plac = callPackage ../development/python-modules/plac { };

This still isn't sorted alphabetically, `pyluach` should be further down, shouldn't it?
