From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpng: fix build on FreeBSD
Date: Mon, 17 Jun 2024 06:04:12 +0000
Message-ID: <318172.r2121948253@nixpkgs.nixlore.dev>
In-Reply-To: <318172@nixpkgs.nixlore.dev>
References: <318172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318172#pullrequestreview-2121948253
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

no rebuilds for `nix-build -A libpng` and `nix-build -A pkgsCross.x86_64-freebsd.libpng` builds successfully.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
