From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treewide: use new cargo fetcher
Date: Fri, 27 Dec 2024 13:14:24 +0000
Message-ID: <357257.c2563691598@nixpkgs.nixlore.dev>
In-Reply-To: <357257@nixpkgs.nixlore.dev>
References: <357257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357257#issuecomment-2563691598
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilazy do you agree with the step of changing to `fetchCargoVendor` first, before we investigate one lockfile mechanism?

Yes, I’m fine with that if others decide it’s a good idea (opinions on a treewide migration seemed mixed in https://github.com/NixOS/nixpkgs/pull/356862, but I have no objection myself) – my reviews were only to ensure that the PRs were not prematurely merged without someone reviewing the migration program’s logic and reproducing its results, as a mass change of FOD hashes across the tree is a worst‐case scenario for Nixpkgs supply‐chain attacks.
