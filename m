From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 14:10:50 +0000
Message-ID: <311156.rc1600116043@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.03c9ae18e1ef@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.03c9ae18e1ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600116043
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/citeproc-py/default.nix b/pkgs/development/python-modules/citeproc-py/default.nix

Please replace `format = setuptools` with `pyproject = true`.
Also, replace `sha256` with `hash`.
