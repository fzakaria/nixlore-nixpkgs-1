From: "nicolasdumitru" <nicolasdumitru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim treesitter plugin conflicts with bundled treesitter grammer
Date: Mon, 22 Apr 2024 18:38:08 +0000
Message-ID: <282927.c2070591260@nixpkgs.nixlore.dev>
In-Reply-To: <282927@nixpkgs.nixlore.dev>
References: <282927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282927#issuecomment-2070591260
X-GitHub-Login: nicolasdumitru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto sure, but it's not just about the incompatibility. That was the only one that I had to manually/imperatively install by running `:TSInstall`, i.e. the only one that didn't get done properly by the Neovim config. What I meant to say is that it's (subjectively) hard to diagnose the issue—(1) you'd think that the config does what it's supposed to do, therefore why do it manually? and (2) it only fails for one of multiple parsers; every single other parser had been installed as intended. It's the kind of thing that can drive you insane for a couple hours if you don't know all these details, especially if you previously had a ~perfectly reliable config.
