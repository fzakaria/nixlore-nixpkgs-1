From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-show-asm tests: Mark `add` as inline(never)
Date: Sat, 20 Jan 2024 15:45:18 +0000
Message-ID: <282351.c1902140395@nixpkgs.nixlore.dev>
In-Reply-To: <282351@nixpkgs.nixlore.dev>
References: <282351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282351#issuecomment-1902140395
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacak the commit needs to confirm to the [commit convention](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). eg: `cargo-show-asm: Mark add as inline(never)`. this can be done using `git commit --amend` or interactive rebase followed by a force push described in step 7 of this [guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests)
