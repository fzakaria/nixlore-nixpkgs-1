From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: 1.8.0 -> 1.8.2 (fixed nix build)
Date: Wed, 23 Apr 2025 22:34:02 +0000
Message-ID: <401156.c2825636454@nixpkgs.nixlore.dev>
In-Reply-To: <401156@nixpkgs.nixlore.dev>
References: <401156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401156#issuecomment-2825636454
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to give an update for everyone, I've verified the MinGW builds are working with this PR.

The FreeBSD builds required an additional change which is now submitted at https://github.com/NixOS/nixpkgs/pull/401250
