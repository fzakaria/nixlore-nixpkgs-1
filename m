From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default port value in Nebula service causes issues on local networks / lighthouse inside same NAT
Date: Sat, 13 Jan 2024 22:55:48 +0000
Message-ID: <277066.c1890788066@nixpkgs.nixlore.dev>
In-Reply-To: <277066@nixpkgs.nixlore.dev>
References: <277066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277066#issuecomment-1890788066
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/slackhq/nebula/blob/v1.8.2/CHANGELOG.md (captured in #279826 + https://github.com/slackhq/nebula/pull/1057)

> Fix multiple routines when listen.port is zero. This was a regression introduced in v1.6.0. (#1057)

Given this, it is probably a good idea to both fix and backport this.
