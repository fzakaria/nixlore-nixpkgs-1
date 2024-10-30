From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-staging: init
Date: Wed, 30 Oct 2024 15:49:02 +0000
Message-ID: <352403.c2447607329@nixpkgs.nixlore.dev>
In-Reply-To: <352403@nixpkgs.nixlore.dev>
References: <352403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352403#issuecomment-2447607329
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe the tests are just really slow on Darwin or maybe I just think they are because the concurrent LLVM build is always hogging the cores… the OpenLDAP dependency definitely makes all the builds that go through Meson a pain, but point taken that it might be too much.

If you think just `rustc`/`cargo` alone would be sensible additions then we can go with that. I sort of want to include basic packages to test the build tools (`hello`, `hello-cpp`, `ripgrep`?) but that again might blow our budget.
