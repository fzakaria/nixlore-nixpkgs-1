From: "mapperfr" <mapperfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.earcut: init at 1.1.5
Date: Fri, 20 Sep 2024 15:04:22 +0000
Message-ID: <343101.rc1768783157@nixpkgs.nixlore.dev>
In-Reply-To: <343101.rc1767544225@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev> <343101.rc1767544225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101#discussion_r1768783157
X-GitHub-Login: mapperfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10,15 +10,21 @@ self: super: with self; {
>  
>    bootstrap = lib.recurseIntoAttrs {
>      flit-core = toPythonModule (callPackage ../development/python-modules/bootstrap/flit-core { });
> -    installer = toPythonModule (callPackage ../development/python-modules/bootstrap/installer {

fixed
