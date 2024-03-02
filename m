From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcitx5: add plasma6 support option
Date: Sat, 02 Mar 2024 02:30:58 +0000
Message-ID: <292607.c1974213428@nixpkgs.nixlore.dev>
In-Reply-To: <292607@nixpkgs.nixlore.dev>
References: <292607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292607#issuecomment-1974213428
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According this pr, is fcitx5 with qt6 only enabled with plasma6Support in the nixos module?

This option is specifically for KCM support, unrelated to immodules.

> Can the qt5 one work with qt6 applications?

We always include both qt5 and qt6 immodules, so they works regardless of plasma6Support.
