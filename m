From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 12 May 2024 08:01:46 +0000
Message-ID: <296581.c2106157544@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#issuecomment-2106157544
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you merged one of my PRs into master and one into staging, I had to merge both of them in order to get this diff to look right. Things should settle down next time staging and master are merged. If you want to review the diff before then you should diff against https://github.com/rhelmot/nixpkgs/commit/ff8f7c5c970a18d3344c8bb678d6eea538c2b675.

I will be traveling until at least Tuesday, so in the interest of accelerating the merge process in hopes of making the 24.05 cutoff, I'm authorizing you (@Ericson2314) to mutate this to your hearts content - this should probably entail opening smaller pull requests for each related set of packages.

I haven't actually been able to test the native freebsd stdenv build yet, on account of it's late and I would need to rebuild the bootstrap files. I have my FreeBSD vm with the jailed nix patches, so I'm in a position to be able to test this pending my return from travel, but you should probably get that same setup if you're interested in testing native FreeBSD before then.
