From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pywlroots: 0.16.8 -> 0.17.0, python3Packages.qtile: 0.25.0 -> 0.26.0, python3Packages.qtile-extras: 0.25.0 -> 0.26.0
Date: Wed, 22 May 2024 09:35:19 +0000
Message-ID: <313604.rc1609629634@nixpkgs.nixlore.dev>
In-Reply-To: <313604.patch.e36811bdcf3e@nixpkgs.nixlore.dev>
References: <313604@nixpkgs.nixlore.dev> <313604.patch.e36811bdcf3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313604#discussion_r1609629634
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12785,9 +12785,7 @@ self: super: with self; {
>  
>    pywizlight = callPackage ../development/python-modules/pywizlight { };
>  
> -  pywlroots = callPackage ../development/python-modules/pywlroots {
> -    wlroots = pkgs.wlroots_0_16;
> -  };
> +  pywlroots = callPackage ../development/python-modules/pywlroots { };

Pass wlroots_0_17
