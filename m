From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/periodic-merge: merge merge-base into haskell-updates
Date: Tue, 24 Dec 2024 11:10:32 +0000
Message-ID: <367709.c2561001113@nixpkgs.nixlore.dev>
In-Reply-To: <367709@nixpkgs.nixlore.dev>
References: <367709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367709#issuecomment-2561001113
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this on my fork (by removing the `if`).

- Successful run: https://github.com/sternenseemann/nixpkgs/actions/runs/12480537165/job/34831522582
- Created merge commit: https://github.com/sternenseemann/nixpkgs/commit/a5e5cf0dac48b66ddc37fcfa85fc95c4867c0a92

Unfortunately, the workflow is pretty slow since it has to do a full fetch of nixpkgs. I don't think we can get the merge base via the GitHub API, unfortunately.
