From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Sun, 04 Aug 2024 18:51:47 +0000
Message-ID: <327976.rc1703347707@nixpkgs.nixlore.dev>
In-Reply-To: <327976.rc1699621438@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev> <327976.rc1699621438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#discussion_r1703347707
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/4.x.nix b/pkgs/development/python-modules/sip/4.x.nix
> @@ -39,11 +45,6 @@ buildPythonPackage rec {
>  
>    enableParallelBuilding = true;
>  
> -  pythonImportsCheck = [

The check now segfaults on my system. I am unsure why, as when I manually test it, it works fine.
