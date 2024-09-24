From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/speechd: avoid by default on headless systems
Date: Tue, 24 Sep 2024 17:22:50 +0000
Message-ID: <330440.c2371884233@nixpkgs.nixlore.dev>
In-Reply-To: <330440@nixpkgs.nixlore.dev>
References: <330440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330440#issuecomment-2371884233
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have collected the necessary options to disable speechd completely and get a smaller installation here https://github.com/NuschtOS/nixos-modules/blob/main/modules/slim.nix

That's actually a good idea. Right now, NixOS is still quite minimal. There's not that much apart from `speechd` on by default on a graphical desktop as specified in `graphical-desktop.nix`?

But, perhaps, if options for the graphical system grow too much, it might be worth considering to offer a slimmer alternative set of defaults, especially for those that only have a WM enabled but no desktop environment.
