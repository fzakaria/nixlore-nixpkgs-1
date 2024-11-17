From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Sun, 17 Nov 2024 21:44:13 +0000
Message-ID: <356803.c2481607631@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2481607631
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would first try to fix the build on the local `nixpkgs`. If it works there your flake should work, too. 
My guess is still that there is something going on with your `nixpkgs` version. 
Can you run `nix build github:nixos/nixpkgs/release-24.05/#python311Packages.dnspython` to confirm?
