From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pylint: 3.0.3 -> 3.1.0
Date: Sun, 03 Mar 2024 21:44:54 +0000
Message-ID: <293087.c1975369296@nixpkgs.nixlore.dev>
In-Reply-To: <293087@nixpkgs.nixlore.dev>
References: <293087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293087#issuecomment-1975369296
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM, but as updating `pylint` causes a massive number of rebuilds, you will have to target the `staging branch`.
Hence, please put this PR in draft mode and rebase it to `staging`. Finally, set the "target branch" to `staging`.
