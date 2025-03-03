From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Mon, 03 Mar 2025 17:41:35 +0000
Message-ID: <262427.c2695116172@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-2695116172
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated to latest versions again.

@cawilliamson Posted this to Discord, see if I can get some traction on it!

@eric-peiffer So, to get this in nix-darwin, we'd need to:
1. Get this PR merged.
2. Get the 2 packages building on Darwin.  A quick test on my end worked for `homebridge`, but it failed for `homebridge-config-ui-x` due to some issues with nodepty.
3. Add a launch daemon service in nix-darwin for homebridge, similar to the systemd one here.
