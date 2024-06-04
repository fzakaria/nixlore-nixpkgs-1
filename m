From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/misc: don't test experimental `nix path-info`
Date: Tue, 04 Jun 2024 08:20:39 +0000
Message-ID: <317125.c2146904740@nixpkgs.nixlore.dev>
In-Reply-To: <317125@nixpkgs.nixlore.dev>
References: <317125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317125#issuecomment-2146904740
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a bit of an overreaction. Changing the test to the new format isn't really a "infinite source of maintainance". Also how do you want to make sure that we actually exercise features, if we never test them anywhere? Breaking a release blocker actually doesn't cause much harm, because all it does is just delaying channel updates a bit. On the other hand having a nix release changing evaluation checksums is a problem that will cause regressions for users. In https://github.com/NixOS/nixpkgs/pull/315927 this now has been added to the nix package itself, so it's more visible when upgrading nix.
