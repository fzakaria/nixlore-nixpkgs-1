From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] libblake3: 1.8.0 -> 1.8.2 (fixed nix build)
Date: Wed, 23 Apr 2025 18:31:19 +0000
Message-ID: <401190.c2825166519@nixpkgs.nixlore.dev>
In-Reply-To: <401190@nixpkgs.nixlore.dev>
References: <401190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401190#issuecomment-2825166519
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `Check cherry-picks` failure appears to be a false positive due to differences in the previously backported release (which necessitated the manual cherry-pick and merge conflict resolve).
