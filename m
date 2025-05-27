From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chawan: 0-unstable-2025-04-18 -> 0-unstable-2025-05-25
Date: Tue, 27 May 2025 00:47:13 +0000
Message-ID: <406717.c2910828684@nixpkgs.nixlore.dev>
In-Reply-To: <406717@nixpkgs.nixlore.dev>
References: <406717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406717#issuecomment-2910828684
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review!

I believe it's better to keep the commits separate in this case. Doing so clarifies the specific timing when Brotli is required and makes it easier to revert the second commit if needed.

Of course, if there's a guiding principle that recommends squashing these commits, I'm happy to respect that. However, based on my understanding of patterns like those seen in  https://github.com/NixOS/nixpkgs/pull/400934, this particular situation doesn't seem to fit the typical use case for squashed commits.

That said, since the documentation PR is still under discussion and not yet merged, I'm happy to follow the package maintainer's suggestion if you think squashing is indeed better for this pattern.
