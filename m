From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 27 Mar 2025 13:41:12 +0000
Message-ID: <393359.c2758087276@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2758087276
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem for neovim/lua. Both ecosystems have seen a surge of activity thanks mostly to the nixvim team. We've updated the nixpkgs manual neovim doc to showcase the new autoconfiguration of neovim (aka autoadd snippets tied to a plugin, and runtimeDeps as well). More neovim plugins have been repackaged as lua derivations with the added benefit of automatic dependencies + more tests enabled. I expect a similar positive trend for 25.11 as well.
