From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeyboard-config: 2.44 -> 2.45
Date: Mon, 11 Aug 2025 14:41:14 +0000
Message-ID: <415214.c3175173512@nixpkgs.nixlore.dev>
In-Reply-To: <415214@nixpkgs.nixlore.dev>
References: <415214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415214#issuecomment-3175173512
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the directory structure changed: https://who-t.blogspot.com/2025/08/xkeyboard-config-245-has-new-install.html

Though the legacy paths are still available through a symlink.

I wonder if we should update various `X11/xkb` path references in Nixpkgs.
