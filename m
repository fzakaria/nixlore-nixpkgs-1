From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanata: filtering device doesn't work
Date: Sun, 19 Jan 2025 17:00:17 +0000
Message-ID: <375065.c2600942933@nixpkgs.nixlore.dev>
In-Reply-To: <375065@nixpkgs.nixlore.dev>
References: <375065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375065#issuecomment-2600942933
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not sound like a NixOS module issue.  It is more like a user config error or an [upstream](https://github.com/jtroo/kanata) bug.

Anyway, please provide your complete config, i.e., `./kanata/kanata.kbd`, and provide kanata log (`journalctl -b -u kanata-internalKeyboard`).
