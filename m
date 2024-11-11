From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Mon, 11 Nov 2024 01:51:00 +0000
Message-ID: <354543.c2467077423@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2467077423
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also the idea of generating Nix expressions that will be easily update-able by nix-update or nixpkgs-update on a per font basis. This can be achieved by writing the hashes into a nix file of each font, and write an update script that will parse upstream's `fonts.json` info of the specific font and treat that only when trying to update.

On the one hand, these fonts are released all together; on the other hand, their individual versioning schema differ so much: some fonts even have no version at all. Unless we use the `master` branch instead and build the fonts from scratch, I don't find per-font update to be very feasible.
