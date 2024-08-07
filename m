From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Wed, 07 Aug 2024 07:03:40 +0000
Message-ID: <327976.rc1706488319@nixpkgs.nixlore.dev>
In-Reply-To: <327976.rc1699621438@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev> <327976.rc1699621438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#discussion_r1706488319
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/4.x.nix b/pkgs/development/python-modules/sip/4.x.nix
> @@ -39,11 +45,6 @@ buildPythonPackage rec {
>  
>    enableParallelBuilding = true;
>  
> -  pythonImportsCheck = [

Following on that email trail, it seems like an upstream bug, which hasn't been resolved. In this case, I agree, we should remove the import check for `sip` for python >=3.12 (as you have done). Maybe we should add a comment explaining this, though. (A link to either the email list, or this comment/PR should do fine)
