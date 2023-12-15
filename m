From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-json: unstable-2023-09-21 -> unstable-2023-03-13
Date: Fri, 15 Dec 2023 10:08:26 +0000
Message-ID: <272136.c1857605916@nixpkgs.nixlore.dev>
In-Reply-To: <272136@nixpkgs.nixlore.dev>
References: <272136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272136#issuecomment-1857605916
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase against `master` after [#271476](https://github.com/NixOS/nixpkgs/pull/271476).

I've left the file location change as a separate commit, based on what is done
when changing a package from the [`Category Hierarchy`][category-hierarchy] to
`pkgs/by-name`. Is this correct or should such commit be squashed?

[category-hierarchy]: <https://github.com/NixOS/nixpkgs/tree/master/pkgs#category-hierarchy>
