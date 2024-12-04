From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Wed, 04 Dec 2024 14:36:02 +0000
Message-ID: <361364.r2478889905@nixpkgs.nixlore.dev>
In-Reply-To: <361364@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#pullrequestreview-2478889905
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since this package doesn't have tests, and is for hardware that you're presumably not testing on, I don't think removing dependencies is a good idea.  We didn't just arbitrarily add those.  You can search the hhd codebase and [see they're being used](https://github.com/search?q=repo%3Ahhd-dev%2Fhhd+lsof&type=code).

I don't want this package to break in the name of ostensible clean up.
