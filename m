From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{nano,vim,emacs}: move editor specific `pathsToLink` to their specific module
Date: Sat, 15 Jun 2024 08:06:26 +0000
Message-ID: <319910.r2120256853@nixpkgs.nixlore.dev>
In-Reply-To: <319910@nixpkgs.nixlore.dev>
References: <319910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319910#pullrequestreview-2120256853
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It is a good idea to put related things together.  However, I do not think the current Nixpkgs is ready for this PR:
- This PR breaks users of `foo` with `programs.foo.enable = false`.
- We do not even have `programs.vim.enable` and `programs.emacs` now.
