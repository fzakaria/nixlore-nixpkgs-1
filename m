From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: 3.3.9 -> 3.3.10. calamares-nixos-extensions: 3.3.18 -> 3.3.19
Date: Sun, 03 Nov 2024 06:16:49 +0000
Message-ID: <352694.c2453312296@nixpkgs.nixlore.dev>
In-Reply-To: <352694@nixpkgs.nixlore.dev>
References: <352694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352694#issuecomment-2453312296
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supposedly it should, but in practice I didn't see it fixed. GNOME works fine for me, but Plasma not. Apparently if kwin is started with locale1, it should work fine by default according to calamares' [keyboard.conf](https://github.com/calamares/calamares/blob/4cd1f0f40299e37e5ba1041142b923f2575232dd/src/modules/keyboard/keyboard.conf#L42-L44), which we do have set in [sddm](https://github.com/NixOS/nixpkgs/blob/0c43a7e9481a34841242ffe2a2a18061cecdea83/nixos/modules/services/display-managers/sddm.nix#L105). So I'm guessing this is more a NixOS specific issue, but I'll need to dig deeper to see.
