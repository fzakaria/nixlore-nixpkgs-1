From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Mon, 02 Jun 2025 18:36:52 +0000
Message-ID: <409458.r2889508083@nixpkgs.nixlore.dev>
In-Reply-To: <409458@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#pullrequestreview-2889508083
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few more steps to get this ready:
1. Your "add maintainer" step should be in its own commit.
2. "wordfence-cli: init at 5.0.1" will come second.
3.  [Squash](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) everything else into into the "`wordfence-cli` commit.  You can use an interactive rebase to do this (select `fixup` for everything after the init commit)
4. One exception: You may want to update the docs in its own commit. This will reduce the scope of any merge issues you may have.
5. Finally, rebase atop master. See step 7 of https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests
