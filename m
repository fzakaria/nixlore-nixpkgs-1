From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boringssl: unstable-2024-09-20 -> 0.20250415.0
Date: Mon, 28 Jul 2025 20:17:01 +0000
Message-ID: <393230.c3129417273@nixpkgs.nixlore.dev>
In-Reply-To: <393230@nixpkgs.nixlore.dev>
References: <393230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393230#issuecomment-3129417273
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now blocked by https://github.com/0x676e67/boring2/issues/90. I tried to update the primp package to remove the unnecessary preBuild script but ran into issues with the patches used by the rquest crate.

Edit: It seems like boring/boring2 is used by a lot of other rust/python/node.js packages, so this isn't a simple fix unfortunately... the boringssl version can't easily be updated in rust dependencies of dependencies of python/js packages.
