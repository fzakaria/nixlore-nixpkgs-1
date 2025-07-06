From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: Doesn't take into account repo files checked out elsewhere than besides the `.git` (read bare) folder
Date: Sun, 06 Jul 2025 16:05:43 +0000
Message-ID: <422940.c3042131869@nixpkgs.nixlore.dev>
In-Reply-To: <422940@nixpkgs.nixlore.dev>
References: <422940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422940#issuecomment-3042131869
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw in the Matrix that this used to work, so I am assuming that the resolve code has another uncovered corner case (sadly) from https://github.com/NixOS/nixpkgs/pull/375493.

Considering the amount of regressions this code caused, I think it is safer to just revert it. Let me do a PR and you can test to see if solves your issue.
