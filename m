From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crates-lsp: init at version 0.4.3
Date: Fri, 14 Feb 2025 18:49:24 +0000
Message-ID: <380675.c2660042168@nixpkgs.nixlore.dev>
In-Reply-To: <380675@nixpkgs.nixlore.dev>
References: <380675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380675#issuecomment-2660042168
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reviewers. I have another [PR](https://github.com/NixOS/nixpkgs/pull/378338) under review that I am waiting to be accepted and merged. That PR also adds me `kpbaks` as a maintainer to the maintainers list. Therefore this PR will refer to a maintainers entry that does not exist on this branch. What is the best way to handle this? Is it to have this PR be put on hold until the other one is resolved?

From a practical perspective, I would suggest to just rebase your `crates-lsp` branch on 67302a21ae9cb0865c80965ec898122b6879d008 to include the addition to the maintainer list in both PRs. This should cause no trouble during merging, and if one of your PRs should get merged, you can just rebase the other one on `nixos/master` to make the addition commit disappear.

I do not know however if such behaviour might be frowned upon for reasons not obvious to me.
