From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trace-cmd: search path properly when running commands
Date: Wed, 17 Jan 2024 00:23:11 +0000
Message-ID: <281277.r1825937348@nixpkgs.nixlore.dev>
In-Reply-To: <281277@nixpkgs.nixlore.dev>
References: <281277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281277#pullrequestreview-1825937348
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM -- looks like the derivations on master vs release-23.11 conflicted due to a treewide change moving from fetchgit -> fetchzip (git.kernel.org)  fb4a93a913e9bf7f46b73aacd8a4986354170c7f  the hashes differ though versions don't. verified that the hashes only differ due to .gitattributes and .gitignore files still located in release-23.11.

Reviewed-by: ghost <ghost@users.noreply.github.com>
