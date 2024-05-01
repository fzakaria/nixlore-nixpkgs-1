From: "iskyd" <iskyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser - Failed to load module "canberra-gtk-module"
Date: Wed, 01 May 2024 18:19:55 +0000
Message-ID: <308290.c2088876755@nixpkgs.nixlore.dev>
In-Reply-To: <308290@nixpkgs.nixlore.dev>
References: <308290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308290#issuecomment-2088876755
X-GitHub-Login: iskyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running it without using 
`nix --extra-experimental-features "nix-command flakes" run --impure github:nix-community/nixGL -- qutebrowser`

Indeed I'm still getting 
`Gtk-Message: 20:16:54.042: Failed to load module "canberra-gtk-module"`
but everything seems to work fine.

I don't know how to run the same thing using --pure
