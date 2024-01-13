From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: fix build with `strictDeps = true;`
Date: Sat, 13 Jan 2024 15:26:26 +0000
Message-ID: <280659.r1820035798@nixpkgs.nixlore.dev>
In-Reply-To: <280659@nixpkgs.nixlore.dev>
References: <280659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280659#pullrequestreview-1820035798
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The failure without this change is `doc/meson.build:107:0: ERROR: Program 'bsdtar' not found or not executable`, `bsdtar` is indeed a build-time dependency.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
