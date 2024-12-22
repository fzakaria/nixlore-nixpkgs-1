From: "tr3foil" <tr3foil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix path used by run0
Date: Sun, 22 Dec 2024 08:59:58 +0000
Message-ID: <343556.c2558383626@nixpkgs.nixlore.dev>
In-Reply-To: <343556@nixpkgs.nixlore.dev>
References: <343556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343556#issuecomment-2558383626
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With [`nixos-rebuild-ng`](https://search.nixos.org/packages?channel=unstable&show=nixos-rebuild-ng) this is no longer an issue, since the rewrite properly calls it's dependencies.
