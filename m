From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: 1.17.7 -> 1.18.1
Date: Sat, 28 Jun 2025 03:59:47 +0000
Message-ID: <398248.c3014919984@nixpkgs.nixlore.dev>
In-Reply-To: <398248@nixpkgs.nixlore.dev>
References: <398248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398248#issuecomment-3014919984
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related upstream issue, seems to be closed, may contain helpful information: https://github.com/mpartel/bindfs/issues/163

This probably fixes #420513 "nixpkgs: Many different packages crash with SIGBUS". We probably can't just backport the fix because the lines failing with `DT_LNK` was added in the fix.

cc maintainers @lovek323 @lovesegfault this is currently causing users of home-manager impermanence some massive pain :(
