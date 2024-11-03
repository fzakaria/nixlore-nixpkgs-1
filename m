From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix custom hardening settings when using `__structuredAttrs = true;`
Date: Sun, 03 Nov 2024 15:51:14 +0000
Message-ID: <353142.c2453474366@nixpkgs.nixlore.dev>
In-Reply-To: <353142@nixpkgs.nixlore.dev>
References: <353142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353142#issuecomment-2453474366
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reminded me that I'd really love to get the faster `uniq` parts of  #119286 into lib so that I'd feel comfortable using unique filters more extensively in the hardening flags so we end up with a normalized result in `NIX_HARDENING_ENABLE`. This could avoid rebuilds arising from e.g. specifying a flag in `hardeningEnable` that's already enabled by default or adding one that's not supported on the platform to `hardeningDisable`.
