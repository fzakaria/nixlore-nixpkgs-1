From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: announce projected `x86_64-darwin` deprecation
Date: Wed, 15 Oct 2025 19:12:07 +0000
Message-ID: <415566.c3407894105@nixpkgs.nixlore.dev>
In-Reply-To: <415566@nixpkgs.nixlore.dev>
References: <415566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415566#issuecomment-3407894105
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. I mostly linked it because it has stats about how many of their users are using `x86_64-darwin`, which while unrepresentative of the total Nixpkgs user base is better than nothing. The impact of this change would be on `x86_64-darwin` users – Apple Silicon users of course can just use `aarch64-darwin`. Though this does not take into account building for `x86_64-darwin` users who don’t run Nix at all using `pkgsStatic`, yes. The reasoning for the timeline here is mostly based on my understanding of our available maintenance and build resources, the decisions other projects have made, and the timing of our updates relating to macOS 27 which could potentially drop support from source releases and the SDK.
