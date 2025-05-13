From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: 47.3 -> 48.2
Date: Tue, 13 May 2025 15:39:58 +0000
Message-ID: <406739.rc2087132996@nixpkgs.nixlore.dev>
In-Reply-To: <406739.rc2086703146@nixpkgs.nixlore.dev>
References: <406739@nixpkgs.nixlore.dev> <406739.rc2086703146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406739#discussion_r2087132996
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix

You can do it in the edit button at the top of the PR.

But since this branch already contains commits that are not in `staging-next` branch, you will need to drop them (e.g. `git rebase --interactive $(git merge-base HEAD staging-next)`) and then force push.
