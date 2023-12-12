From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Changes to build GHC 9.8 (and HLS) on `aarch64-darwin`
Date: Tue, 12 Dec 2023 12:21:05 +0000
Message-ID: <273710.r1777317062@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710#pullrequestreview-1777317062
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this! Some notes while we wait on @maralorn for input on HLS.

Also please

* rebase your branch on top of `haskell-updates`, there should be no merge commits in PR branches,
* make sure your commit messages conform to the [contributing guideline](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
* Related fixup commits are squashed together (e.g. https://github.com/NixOS/nixpkgs/pull/273710/commits/6c790244c250d72905193da735097c9cce4512be and https://github.com/NixOS/nixpkgs/pull/273710/commits/2f965e4ef6fa540d48bb6d7f048ac5aed0d8f25c)
