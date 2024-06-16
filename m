From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: fix version script with lld 17+
Date: Sun, 16 Jun 2024 07:19:44 +0000
Message-ID: <319976.r2121138149@nixpkgs.nixlore.dev>
In-Reply-To: <319976@nixpkgs.nixlore.dev>
References: <319976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319976#pullrequestreview-2121138149
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build -A pkgsLLVM.libbsd` builds and no-rebuilds for `nix-build -A libbsd`.

can target master

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
