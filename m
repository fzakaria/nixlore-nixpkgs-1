From: "savedra1" <savedra1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipse: init at 0.0.6
Date: Wed, 13 Mar 2024 13:51:08 +0000
Message-ID: <293722.c1994456324@nixpkgs.nixlore.dev>
In-Reply-To: <293722@nixpkgs.nixlore.dev>
References: <293722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293722#issuecomment-1994456324
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the Hydra build info [here](https://hydra.nixos.org/build/252991633#tabs-summary) that suggests installation using `nix-env -i /nix/store/gi1li356jwr1h2nx67hf14vly3gz1wi2-clipse-0.0.6 --option binary-caches https://cache.nixos.org` which does work on my machine, can't see how to build this into my configuration.nix file though still.
