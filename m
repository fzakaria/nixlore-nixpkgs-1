From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: refactor to reduce downstream closure size
Date: Wed, 03 Jan 2024 00:47:27 +0000
Message-ID: <277224.c1874730686@nixpkgs.nixlore.dev>
In-Reply-To: <277224@nixpkgs.nixlore.dev>
References: <277224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277224#issuecomment-1874730686
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I remembered how I've sometimes tested staging PRs in the past. You can check out a PR locally and run `nixpkgs-review rev HEAD` (for single-commit PRs) and it will build changed derivations vs master rather than whatever branch it's targeting (i.e. staging).

I'm running that now, will report back. Some of these leaf packages are pretty hefty so might take a day or so. Current status:

`[1/234/958 built (1 failed), 5395 copied (89820.4/89841.1 MiB), 25619.0 MiB DL]`
