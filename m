From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser - Failed to load module "canberra-gtk-module"
Date: Wed, 01 May 2024 16:15:16 +0000
Message-ID: <308290.c2088701496@nixpkgs.nixlore.dev>
In-Reply-To: <308290@nixpkgs.nixlore.dev>
References: <308290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308290#issuecomment-2088701496
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried with [nixGL](https://github.com/nix-community/nixGL) and it works fine.

With or without `nix-shell --pure`?

On a non-NixOS system I'm afraid you need to use nixGL, unless you disable hardware acceleration entirely.
The canberrak-gtk-module error, though, is probably due to an impurity in your environment, given it disappears when running in `nix-shell --pure`.
