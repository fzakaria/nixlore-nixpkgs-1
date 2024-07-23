From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: set sysconfdir as /etc
Date: Tue, 23 Jul 2024 22:44:34 +0000
Message-ID: <329269.c2246429986@nixpkgs.nixlore.dev>
In-Reply-To: <329269@nixpkgs.nixlore.dev>
References: <329269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329269#issuecomment-2246429986
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that the old `--confloaddir` option was dropped when they changed from waf to meson.

Therefore, only by patching the upstream source code you can use writable root dirs.

Further, this usage of external state goes against Nix/Nixpkgs/NixOS hermeticism.

I will close this.
