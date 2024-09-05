From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fiona: 1.9.6 -> 1.10.0
Date: Thu, 05 Sep 2024 08:28:31 +0000
Message-ID: <339443.rc1745036769@nixpkgs.nixlore.dev>
In-Reply-To: <339443.rc1744971216@nixpkgs.nixlore.dev>
References: <339443@nixpkgs.nixlore.dev> <339443.rc1744971216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339443#discussion_r1745036769
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiona/default.nix b/pkgs/development/python-modules/fiona/default.nix
> @@ -87,12 +95,12 @@ buildPythonPackage rec {
>  
>    doInstallCheck = true;
>  
> -  meta = with lib; {

This is the currently recommended styling. `with lib;` is discouraged now.
So, I took this opportunity to remove it.
