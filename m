From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fiona: 1.9.6 -> 1.10.0
Date: Thu, 05 Sep 2024 07:42:43 +0000
Message-ID: <339443.rc1744971216@nixpkgs.nixlore.dev>
In-Reply-To: <339443.patch.af3fb9d61b70@nixpkgs.nixlore.dev>
References: <339443@nixpkgs.nixlore.dev> <339443.patch.af3fb9d61b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339443#discussion_r1744971216
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiona/default.nix b/pkgs/development/python-modules/fiona/default.nix
> @@ -87,12 +95,12 @@ buildPythonPackage rec {
>  
>    doInstallCheck = true;
>  
> -  meta = with lib; {

Why is this `with lib;` removed ?
