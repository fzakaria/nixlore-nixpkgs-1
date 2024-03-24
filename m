From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 24 Mar 2024 16:57:38 +0000
Message-ID: <296581.c2016869822@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#issuecomment-2016869822
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'll be a pain, but I can parallelize this pull request and then fix the aftermath after everything is merged. My goal was definitely to make it so that I had the absolute minimum product I could guarantee would still work (i.e. still hashed to the same value), and with the amount of fudging that was necessary to make it so that CI passed and all the review concerns were satisfied, I don't think things would merge cleanly.

Would it be reasonable instead for me or someone else to subdivide this pull request informally and provide a "review checklist" in the initial post (editable by maintainers) that individual reviewers should check pieces off of as they reviewed them, then we merge it once it's been fully reviewed? That way I can keep ahold of the conflicts and the correctness.
