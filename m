From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Regression test for libvirt NSS modules
Date: Mon, 01 Jul 2024 19:38:07 +0000
Message-ID: <323728.r2152128345@nixpkgs.nixlore.dev>
In-Reply-To: <323728@nixpkgs.nixlore.dev>
References: <323728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323728#pullrequestreview-2152128345
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Pulled it again and now it works. `nix build .#nixosTests.libvirtd` succeeded.

Reviewed-by: jchv <jchv@users.noreply.github.com>
