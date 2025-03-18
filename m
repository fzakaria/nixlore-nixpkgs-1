From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: 1.6.1 -> 1.7.0; enable TBB multi-threading support
Date: Tue, 18 Mar 2025 21:40:26 +0000
Message-ID: <390458.c2734805358@nixpkgs.nixlore.dev>
In-Reply-To: <390458@nixpkgs.nixlore.dev>
References: <390458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390458#issuecomment-2734805358
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One question I have about the `tbb` dependency: `libblake3` supports at least `tbb` version `2021_11` but here I've opted to use the latest available in nixpkgs which is `2022_0`.

However, I've noticed that version `2022_0` doesn't seem to be available yet for `nix` (building via the flake), where I intend to use this feature.

I suppose maybe it doesn't matter because `nix` would still need to update `nixpkgs` in order to have access to the current `libblake3` (or specify a custom local package where it doesn't matter) so at that point the latest `tbb` should also be available.

Any thoughts on this?
