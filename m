From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove executable bit from .nix files
Date: Sat, 14 Sep 2024 11:02:46 +0000
Message-ID: <341771.r2304427776@nixpkgs.nixlore.dev>
In-Reply-To: <341771@nixpkgs.nixlore.dev>
References: <341771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341771#pullrequestreview-2304427776
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`maintainers/scripts/update.nix` is a script but it currently does not have a shebang.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
