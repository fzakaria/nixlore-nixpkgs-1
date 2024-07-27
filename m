From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build profile. There is a conflict [cinnamon, 24.05]
Date: Sat, 27 Jul 2024 16:13:03 +0000
Message-ID: <330243.c2254189966@nixpkgs.nixlore.dev>
In-Reply-To: <330243@nixpkgs.nixlore.dev>
References: <330243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330243#issuecomment-2254189966
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cinnamon` is not a package - it is a set, thought removed on current `unstable`
So you probably want `cinnamon-common` on `unstable` or `cinnamon.cinnamon-common` on `24.05` (or older `unstable`).
Same with `gnome` and `xfce`, you can check on search.nixos.org:
https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=gnome
https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=xfce
