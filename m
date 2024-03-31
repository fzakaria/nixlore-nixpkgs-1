From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: 1.22.10 -> 1.23.1
Date: Sun, 31 Mar 2024 15:10:30 +0000
Message-ID: <300489.r1970309729@nixpkgs.nixlore.dev>
In-Reply-To: <300489@nixpkgs.nixlore.dev>
References: <300489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300489#pullrequestreview-1970309729
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello!

Please take a quick look at the [commit conventions]. In this case, the commit (and PR) should be titled, I believe, `moon: 1.22.10 -> 1.23.1`.

Also, the build fails, looks like it needs some async recursion changes in Rust 1.77, so this PR will need to be rebased after #298340 lands.

Otherwise, diff LGTM.

[commit conventions]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
