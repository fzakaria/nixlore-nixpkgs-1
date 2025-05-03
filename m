From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vim: update example of package option
Date: Sat, 03 May 2025 20:30:57 +0000
Message-ID: <403998.r2813299975@nixpkgs.nixlore.dev>
In-Reply-To: <403998@nixpkgs.nixlore.dev>
References: <403998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403998#pullrequestreview-2813299975
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If you want to create a PR only for the stable branch (NixOS 24.11), the branch to use is `release-24.11` instead of `nixos-24.11`.  However, in this case, it is better to create this PR for the unstable branch (`master` is the branch to use) and let our bot backport it to the stable branch.  You can find more info [here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#flow-of-merged-pull-requests) and [here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)
