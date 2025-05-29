From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix version in about page
Date: Thu, 29 May 2025 19:37:34 +0000
Message-ID: <411803.r2879411516@nixpkgs.nixlore.dev>
In-Reply-To: <411803@nixpkgs.nixlore.dev>
References: <411803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411803#pullrequestreview-2879411516
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given that the version is pretty easily modifiable with `jq`, and it only has to be done in a single place, I think this is pretty stable to keep, we probably do not have to modify it at all in subsequent releases.

It does suck that upstream isn't willing to track their versions properly in the JSON file, since it seems like a fairly trivial thing to ensure upon release. But I digress.

Reviewed-by: water-sucks <water-sucks@users.noreply.github.com>
