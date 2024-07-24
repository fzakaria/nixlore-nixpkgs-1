From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.color-theme-solarized: 0-unstable-2017-10-24 -> 0-unstable-2023-02-09
Date: Wed, 24 Jul 2024 16:21:49 +0000
Message-ID: <329648.c2248430781@nixpkgs.nixlore.dev>
In-Reply-To: <329648@nixpkgs.nixlore.dev>
References: <329648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329648#issuecomment-2248430781
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this bump, there is a commit [Remove color-theme support](https://github.com/sellout/emacs-color-theme-solarized/commit/30dfe48d811fbbe7180bda3b98bf10e4037b6061).  Could you remove this line `packageRequires = [ color-theme ];` from its nix expression? @AndersonTorres
