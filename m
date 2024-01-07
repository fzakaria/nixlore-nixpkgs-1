From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `lib.callPackageWith`: Use abort again instead of throw and fix evaluation errors caused by it
Date: Sun, 07 Jan 2024 22:29:53 +0000
Message-ID: <278777.c1880199061@nixpkgs.nixlore.dev>
In-Reply-To: <278777@nixpkgs.nixlore.dev>
References: <278777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278777#issuecomment-1880199061
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebased and pushed another commit to fix another failure that's since been introduced on master. I'll merge this PR as soon as ofborg passes so we fix this for PRs going forward.

Note that even after merging, new failures on master may be introduced from PRs that already passed CI.
