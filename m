From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix_2_3 fails in test tests/add.sh sometimes
Date: Mon, 11 Mar 2024 08:15:07 +0000
Message-ID: <294433.c1987842449@nixpkgs.nixlore.dev>
In-Reply-To: <294433@nixpkgs.nixlore.dev>
References: <294433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294433#issuecomment-1987842449
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is flakiness in the upstream Nix test suite.

I heard it got better, as in, there's been some flakiness fixes, but those were not backported to 2.3 yet. Someone needs to dig into this to get it less flaky.
