From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-repart broken when emulating aarch64
Date: Sat, 30 Aug 2025 15:32:00 +0000
Message-ID: <311978.c3239346140@nixpkgs.nixlore.dev>
In-Reply-To: <311978@nixpkgs.nixlore.dev>
References: <311978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311978#issuecomment-3239346140
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this issue is back, due to now both `fakeroot` and `unshare` being used: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/image/repart-image.nix#L206
