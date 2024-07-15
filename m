From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 15 Jul 2024 15:10:49 +0000
Message-ID: <272380.c2228736634@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2228736634
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the `pkgs/by-name` check failure, [this](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions) would've been an option (cc @roberth). Not a big deal though, the CI failure [pointed out](https://github.com/NixOS/nixpkgs/actions/runs/9909638002/job/27378142129) that it wouldn't break other PRs:

> This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.
