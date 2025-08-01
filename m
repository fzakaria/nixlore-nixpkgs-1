From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: update oldestSupportedRelease to 2505
Date: Fri, 01 Aug 2025 13:44:42 +0000
Message-ID: <421510.c3144647529@nixpkgs.nixlore.dev>
In-Reply-To: <421510@nixpkgs.nixlore.dev>
References: <421510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421510#issuecomment-3144647529
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this pull request out locally, and I was able to reproduce the evaluation failure by running this command: `nix-build ci -A eval.full --argstr chunkSize 8000`. I then tried rebasing this pull request’s branch on the `master` branch. When I ran that same command on the rebased branch, the evaluation failure went away.

I recommend pushing a new version of this pull request that’s been rebased on the `master` branch so we can check to see if there are any other CI failures.
