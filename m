From: "fr33zing" <fr33zing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad-realthunder: init at 2023.01.31
Date: Tue, 12 Dec 2023 04:05:17 +0000
Message-ID: <273555.rc1423377780@nixpkgs.nixlore.dev>
In-Reply-To: <273555.rc1423263802@nixpkgs.nixlore.dev>
References: <273555@nixpkgs.nixlore.dev> <273555.rc1423263802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273555#discussion_r1423377780
X-GitHub-Login: fr33zing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/generic.nix b/pkgs/applications/graphics/freecad/generic.nix
> @@ -0,0 +1,175 @@
> [...]
> +, soqt
> +, spaceNavSupport ? stdenv.isLinux
> +, swig
> +, vtk
> +, wrapQtAppsHook
> +, wrapGAppsHook
> +, xercesc
> +, zlib

done
