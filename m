From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libAppleWM: 1.4.1 -> 1.4.1-unstable-2021-01-04
Date: Wed, 30 Oct 2024 20:12:37 +0000
Message-ID: <351776.c2448274871@nixpkgs.nixlore.dev>
In-Reply-To: <351776@nixpkgs.nixlore.dev>
References: <351776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351776#issuecomment-2448274871
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, though considering there’s been no commits in almost four years and no release for 13 I suspect that’s not a pressing issue. XQuartz is effectively the only consumer of this library and ships the Git HEAD, so there’s presumably essentially no incentive to perform an actual release. Hopefully Xorg packages will become normal before they tag another release in 2038 or something.
