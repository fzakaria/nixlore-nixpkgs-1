From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: remove vrthra, cpages and lovek323 from meta.maintainers
Date: Thu, 04 Jul 2024 12:38:07 +0000
Message-ID: <324539.rc1665653000@nixpkgs.nixlore.dev>
In-Reply-To: <324539.patch.3cbea455e7cc@nixpkgs.nixlore.dev>
References: <324539@nixpkgs.nixlore.dev> <324539.patch.3cbea455e7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324539#discussion_r1665653000
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
> @@ -69,6 +69,6 @@ tcl.mkTclDerivation {
>      homepage = "https://www.tcl.tk/";
>      license = licenses.tcltk;
>      platforms = platforms.all;
> -    maintainers = with maintainers; [ lovek323 vrthra ];

Here too.
