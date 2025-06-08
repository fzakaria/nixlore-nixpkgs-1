From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kagiapi: init at 0.2.1-unstable-2025-04-18
Date: Sun, 08 Jun 2025 05:58:02 +0000
Message-ID: <414783.rc2134438948@nixpkgs.nixlore.dev>
In-Reply-To: <414783.rc2134106374@nixpkgs.nixlore.dev>
References: <414783@nixpkgs.nixlore.dev> <414783.rc2134106374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414783#discussion_r2134438948
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7374,6 +7374,8 @@ self: super: with self; {
>  
>    kaggle = callPackage ../development/python-modules/kaggle { };
>  
> +  kagiapi = callPackage ../development/python-modules/kagiapi { };
> +

Putting the derivation into `pkgs/development/python-modules/` was a deliberate decision on my part. It felt like the more fitting place for a pure python package that isn't really an application in and of itself (see also [the language framework page for that](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#building-packages-and-applications-building-packages-and-applications)).
In that light this would be necessary, but feel free to correct me if I'm wrong.
