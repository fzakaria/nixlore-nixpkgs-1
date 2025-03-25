From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: use older tbb version on macOS
Date: Tue, 25 Mar 2025 20:31:05 +0000
Message-ID: <393048.c2752444272@nixpkgs.nixlore.dev>
In-Reply-To: <393048@nixpkgs.nixlore.dev>
References: <393048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393048#issuecomment-2752444272
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Can you tell me how to reproduce this? What commands are you running?

~~I see from your comment [here](https://github.com/NixOS/nix/pull/12676#issuecomment-2747598458) that you are seeing crashes during early initialization even on `master`, aside from the BLAKE3 stuff.~~

~~I just tried to get nix compiling on my ARM macOS system and also am getting crashes (on `master`) just from trying to enter the dev environment with `nix develop`. So I can't seem to get to a point where I can even try to debug this.~~

EDIT: The issue I mentioned was unrelated; now resolved.
