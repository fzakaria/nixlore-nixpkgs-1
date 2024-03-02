From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbe: patch /tmp to ${TMPDIR:-/tmp} on tests and enable parallel building
Date: Sat, 02 Mar 2024 11:40:50 +0000
Message-ID: <292660.c1974773008@nixpkgs.nixlore.dev>
In-Reply-To: <292660@nixpkgs.nixlore.dev>
References: <292660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292660#issuecomment-1974773008
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 292660` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- himitsu-firefox

  16 packages built:

- bonsai
- hare
- hare.man
- hareThirdParty.hare-compress
- hareThirdParty.hare-ev
- hareThirdParty.hare-json
- hareThirdParty.hare-png
- hareThirdParty.hare-ssh
- hareThirdParty.hare-toml
- harec
- haredo
- haredo.man
- himitsu
- qbe
- treecat
- treecat.man
