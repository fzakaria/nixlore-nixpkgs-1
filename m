From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kshutdown: init at 5.91-beta
Date: Mon, 25 Mar 2024 13:05:23 +0000
Message-ID: <298729.c2017968111@nixpkgs.nixlore.dev>
In-Reply-To: <298729@nixpkgs.nixlore.dev>
References: <298729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298729#issuecomment-2017968111
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/applications/kde` is for KDE Gear applications built for kf5/plasma5 and `pkgs/kde/gear` is for KDE Gear applications built for kf6/plasma6 - you shouldn't be including anything else in there. Instead drop it under `pkgs/by-name/ks/kshutdown` and you then have to use the regular `stdenv.mkDerivation` to build it.
