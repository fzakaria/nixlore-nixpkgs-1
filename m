From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add mailutils support
Date: Tue, 26 Mar 2024 17:37:10 +0000
Message-ID: <291209.c2021074709@nixpkgs.nixlore.dev>
In-Reply-To: <291209@nixpkgs.nixlore.dev>
References: <291209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291209#issuecomment-2021074709
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't want to cherry-pick changes from a PR on my own branch, I just want to use the PR itself

Maybe `applyPatches` is what you are looking for?
It works pretty well if
- you only use Nixpkgs packages but not other things such as modules
- your patches have no conflict (otherwise messing with git is inevitable)

> In the end they would both use overlays

I do not think overlays can be used to apply PRs which change modules.
