From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: init
Date: Mon, 25 Nov 2024 22:17:34 +0000
Message-ID: <358941.r2459621846@nixpkgs.nixlore.dev>
In-Reply-To: <358941@nixpkgs.nixlore.dev>
References: <358941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358941#pullrequestreview-2459621846
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for packaging this!

I left a couple small comments but the code looks very good and is pretty much ready to merge as far as I'm concerned.

postmarketOS has a cool feature on the PinePhone, where you can hold a volume button and press the power button three times to get to a shell if the GUI is not responding. This package and module are the first step towards bringing this feature to NixOS. What's your use-case or motivation for this package and module?
