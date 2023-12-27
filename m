From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix source download
Date: Wed, 27 Dec 2023 13:18:06 +0000
Message-ID: <277063.c1870299924@nixpkgs.nixlore.dev>
In-Reply-To: <277063@nixpkgs.nixlore.dev>
References: <277063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277063#issuecomment-1870299924
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixos 22.11 EOL is 30 Jun 2023

I understand. However, `ofborg` still uses 22.11: https://github.com/NixOS/ofborg/blob/released/flake.nix#L3 . So what would be the proposed way to handle this if we can't fix 22.11 in `nixpkgs`?
