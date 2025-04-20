From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2gokdriveclient: init at 0.0.0.1-unstable-2025-09-10
Date: Sun, 20 Apr 2025 07:03:07 +0000
Message-ID: <400046.c2817032603@nixpkgs.nixlore.dev>
In-Reply-To: <400046@nixpkgs.nixlore.dev>
References: <400046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400046#issuecomment-2817032603
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first contribution as the label mentions and it might be a bit clumsy.

I took inspiration from the `x2goclient` dev and because of that:
- introduced the Qt build in `applications/network/remote` instead of `by-name/x2`
- defined it in `top-level/all-packages.nix`
- used `rec` as the `x2goclient` dev does.  

Following the documentation and hello world example didn't work for me with the standard `callPackage` call when I tried so I took what `x2goclient` did and used `libsForQt5.callPackage` in `all-packages.nix`. I didn't find firstie guidance on this either so ... if there is any, i'd appreciate you to point me in that direction.
