From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Sat, 30 Aug 2025 08:24:20 +0000
Message-ID: <422871.c3239088694@nixpkgs.nixlore.dev>
In-Reply-To: <422871@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#issuecomment-3239088694
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is looking better than #438424 indeed!
I know @doronbehar is busy for the next several weeks.
I take the responsibility of merging this to unblock the many consumers of `mpi4py`. Considering the small size of the diff, it will be easy to revert if necessary.
