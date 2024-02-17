From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.samba: don't configure `waf` in parallel on 32-bit systems
Date: Sat, 17 Feb 2024 04:16:51 +0000
Message-ID: <289405.r1886462840@nixpkgs.nixlore.dev>
In-Reply-To: <289405@nixpkgs.nixlore.dev>
References: <289405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289405#pullrequestreview-1886462840
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified via `nix build github:NixOS/nixpkgs/9e38b7b0fb88a7ce82749d9ebcdeb3133fc371c8#samba --system i686-linux`

Fixes the issue, thanks @trofi :tada:

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
