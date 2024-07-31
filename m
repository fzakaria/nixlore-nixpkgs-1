From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygatt: drop nose
Date: Wed, 31 Jul 2024 20:02:33 +0000
Message-ID: <330688.rc1699039945@nixpkgs.nixlore.dev>
In-Reply-To: <330688.rc1698926163@nixpkgs.nixlore.dev>
References: <330688@nixpkgs.nixlore.dev> <330688.rc1698926163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330688#discussion_r1699039945
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygatt/default.nix b/pkgs/development/python-modules/pygatt/default.nix
> @@ -2,51 +2,56 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "pygatt";
> -  version = "4.0.5";
> +  version = "4.0.5-unstable-2021-09-13";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.5";

I agree that we can and should drop disabled when the lower bounds exceed our supported range. It is effectively dead code at that point.
