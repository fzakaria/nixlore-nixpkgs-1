From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno: fix css issue with patch file
Date: Fri, 05 Jul 2024 08:01:04 +0000
Message-ID: <324697.r2160172628@nixpkgs.nixlore.dev>
In-Reply-To: <324697@nixpkgs.nixlore.dev>
References: <324697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324697#pullrequestreview-2160172628
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for you contribution, I tested on x86_64-linux, works as expected:

![bruno-css](https://github.com/NixOS/nixpkgs/assets/29818440/2b51879c-3684-4469-968a-60f4905eca59)

Just a nit with git: don't merge branches like master/nixos-unstable into a feature branch like this, instead rebase if necessary. There are no merge conflicts without that merge commit or rebasing, so it can be deleted.
You can delete the merge commit by resetting to the previous commit: `git reset --hard d6c9297e46493e307005ff313c63528994c32cdf` then push your local branch to github with `git push --force`.
