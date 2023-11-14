From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.xdg: fetch from PyPI instead of GitHub
Date: Tue, 14 Nov 2023 16:19:03 +0000
Message-ID: <267436.c1810593793@nixpkgs.nixlore.dev>
In-Reply-To: <267436@nixpkgs.nixlore.dev>
References: <267436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267436#issuecomment-1810593793
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What we want here is [`xdg`](https://pypi.org/project/xdg/), not [`xdg-base-dirs`](https://pypi.org/project/xdg-base-dirs/)

seems reasonable. [xdg-base-dirs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/xdg-base-dirs/default.nix) is already on nixpkgs.

see  #231868 which added [xdg-base-dirs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/xdg-base-dirs/default.nix) 

see  #235851 which tried to convert users of xdg -> xdg-base-dirs
