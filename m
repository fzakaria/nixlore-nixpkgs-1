From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Tue, 29 Oct 2024 10:00:57 +0000
Message-ID: <322512.c2443761730@nixpkgs.nixlore.dev>
In-Reply-To: <322512@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#issuecomment-2443761730
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais Oh damn, yeah that's something that didn't occur to me in advance. Looks like `nix-shell . -A $pkg` works, which seems satisfactory to me.

Does it? It doesn't seem to for me (CppNix 2.24.9). `nix-shell default.nix -A $pkg` or `nix-shell '<nixpkgs/default.nix>' -A $pkg` does work.
