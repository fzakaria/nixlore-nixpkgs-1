From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellwerksim-launcher: init at 1.0.0
Date: Sat, 02 Mar 2024 21:11:12 +0000
Message-ID: <292862.c1974910416@nixpkgs.nixlore.dev>
In-Reply-To: <292862@nixpkgs.nixlore.dev>
References: <292862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292862#issuecomment-1974910416
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like, this is more a packaging of Stellwerk Sim with a rust wrapper, the other alternative would have been to introduce a new nix module with reference to a local file (for login credentials), which wouldn't have been very reproducible, and would be a headache for everyone trying to just install the game.
