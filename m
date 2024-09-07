From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matterbridge: 1.26.0 -> 1.26.0-unstable-2024-08-27
Date: Sat, 07 Sep 2024 07:45:45 +0000
Message-ID: <338232.r2287445167@nixpkgs.nixlore.dev>
In-Reply-To: <338232@nixpkgs.nixlore.dev>
References: <338232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338232#pullrequestreview-2287445167
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the changes and upstream issues this "bump" looks OK.

The only breaking change I spotted is the removal of Gitter specific support since they moved to Matrix, the rest of the changes are bugfixes /dep upgrades.

https://github.com/42wim/matterbridge/compare/6dafebc7cc7863e40840488a6e673f918965b0a4...c4157a4d5b49fce79c80a30730dc7c404bacd663
https://github.com/42wim/matterbridge/issues/2182

The package builds, I will try to test some bridges.

Result of `nixpkgs-review pr 338232` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- matterbridge
