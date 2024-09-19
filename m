From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.earcut: init at 1.1.5
Date: Thu, 19 Sep 2024 20:19:17 +0000
Message-ID: <343101.rc1767544225@nixpkgs.nixlore.dev>
In-Reply-To: <343101.patch.1131c5b12f92@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev> <343101.patch.1131c5b12f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101#discussion_r1767544225
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10,15 +10,21 @@ self: super: with self; {
>  
>    bootstrap = lib.recurseIntoAttrs {
>      flit-core = toPythonModule (callPackage ../development/python-modules/bootstrap/flit-core { });
> -    installer = toPythonModule (callPackage ../development/python-modules/bootstrap/installer {

Did your editor autoformatter touched this file? Or maybe nixfmt? Maybe let's just keep the earcut part 😆
