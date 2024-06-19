From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` hangs when building/switching system
Date: Wed, 19 Jun 2024 17:34:39 +0000
Message-ID: <319440.c2179221881@nixpkgs.nixlore.dev>
In-Reply-To: <319440@nixpkgs.nixlore.dev>
References: <319440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319440#issuecomment-2179221881
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure exactly _how long_ you have to run it, but expect it to take a very, very long time -- since it has to hash and check every single package in the Nix store.

On the machine this happened on, it had an AMD Ryzen 7 5700X & a fast NVME boot drive -- and it ended up taking probably around 4 hours. I expect on lesser hardware it could take literally days, depending on how big your system configuration is.

My recommendation is generally to try just leaving it and being patient, and see if the damn thing can eventually fix itself.
