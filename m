From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libblake3: fix FreeBSD cross-compile builds
Date: Thu, 24 Apr 2025 17:32:34 +0000
Message-ID: <401250.c2828358311@nixpkgs.nixlore.dev>
In-Reply-To: <401250@nixpkgs.nixlore.dev>
References: <401250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401250#issuecomment-2828358311
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some changes addressing the reviews, notably adding the `tbb` patch for the other newer `tbb` releases and removing the override for `patchPhase`.
