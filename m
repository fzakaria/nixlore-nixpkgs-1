From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: "KDE6" prep, part 1
Date: Fri, 01 Dec 2023 20:07:36 +0000
Message-ID: <271444.rc1412530697@nixpkgs.nixlore.dev>
In-Reply-To: <271444.patch.d0de262839bd@nixpkgs.nixlore.dev>
References: <271444@nixpkgs.nixlore.dev> <271444.patch.d0de262839bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271444#discussion_r1412530697
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
> @@ -31,6 +31,7 @@
>  , swig
>  , enableQt ? false
>  , libsForQt5

Redundant given the next line?
