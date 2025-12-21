From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiled-exchange-2: init at 0.9.4
Date: Sun, 21 Dec 2025 15:42:37 +0000
Message-ID: <378980.c3678913135@nixpkgs.nixlore.dev>
In-Reply-To: <378980@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980#issuecomment-3678913135
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got around to set up a nix dev shell for exiled exchange: https://github.com/chrisheib/Exiled-Exchange-2/blob/fix_for_nixos/shell.nix

Wrapping electron for this in nix is a bit of a hassle and requires and extra patch to main/build/script.mjs: https://github.com/chrisheib/Exiled-Exchange-2/commit/39347bc33f192ceaaf79590eb147c7cd20a7c1f9#diff-a1ce6e9097d44ca6552bf6adafd42364b91e82c4a38184456cb100519ed98e2f

With this it shouldn't be too hard to setup a native build from source as derivation.
