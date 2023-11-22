From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.Nvim-R: init at 2023-11-16
Date: Wed, 22 Nov 2023 17:20:04 +0000
Message-ID: <268384.c1823184904@nixpkgs.nixlore.dev>
In-Reply-To: <268384@nixpkgs.nixlore.dev>
References: <268384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268384#issuecomment-1823184904
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > I havent been able to test all that much
 
 considering your change is a one-liner I guess not. I dont see why we should undergo the maintainance that comes with a new package if you weren't motivated enough to test it. 
 
 TIP: `nix run nixpkgs#vimPluginsUpdater -- update` to actually generate the nix derivation that you can build and test
