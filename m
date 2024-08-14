From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Wed, 14 Aug 2024 09:56:19 +0000
Message-ID: <332957.c2288336452@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2288336452
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xen-guest-agent` fixed this on their main branch 3 months ago: https://gitlab.com/xen-project/xen-guest-agent/-/commit/89aeb4eb98bb9b84cc6a38cede45c1846bcec20d
we're running the lastest tag `0.4.0`, which is 6 months old

should we bump `xen-guest-agent` to an unstable version? or should we wait for `0.5.0` ?
