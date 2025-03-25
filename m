From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Tue, 25 Mar 2025 12:53:34 +0000
Message-ID: <391950.c2751164307@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2751164307
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd need a few days to take a look here.

My gut feeling was "meh" at first, but it's probably unjustified by now since it's probably based on the fact that I packaged JIT support a few years ago and made it its own package because of the obscene closure bloat that would've caused. Anyways, I'd like to think about this for a bit first before this lands.
