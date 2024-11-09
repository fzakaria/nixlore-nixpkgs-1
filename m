From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate packages to pkgs/by-name, take 1
Date: Sat, 09 Nov 2024 12:40:09 +0000
Message-ID: <354531.c2466199578@nixpkgs.nixlore.dev>
In-Reply-To: <354531@nixpkgs.nixlore.dev>
References: <354531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354531#issuecomment-2466199578
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 354531` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

I consider the criteria and checks used by the script to be adequately conservative. There will be conflicts for open PRs, but that seems unavoidable; we could skip packages that have PRs active in a recent time‐frame but Git is decent at handling renames, so I think that’s probably not necessary, especially since so many PRs enact these moves themselves lately. Let’s get this done 🚀

If there are unforeseen painful consequences, I will try to revert ASAP.
