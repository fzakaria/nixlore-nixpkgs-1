From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_haskellPackages.xmonad-contrib_0.18.0_?= =?utf-8?q?=E2=86=92_0.18.1?=
Date: Fri, 20 Sep 2024 09:23:47 +0000
Message-ID: <340712.c2363269897@nixpkgs.nixlore.dev>
In-Reply-To: <340712@nixpkgs.nixlore.dev>
References: <340712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340712#issuecomment-2363269897
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I think this will not change the underlying `xmonad` build and provided set of libraries. As far I can see, you need to use a Haskell package set with `xmonad` version 0.18. For example,

    services.xserver.windowManager.xmonad.haskellPackages = pkgs.haskell.packages.ghc98

Then you have `xmonad 0.18`. But then you still need to use `xmonad-contrib` v 0.18.1. I am not sure if this is available.
