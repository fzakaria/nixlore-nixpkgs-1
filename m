From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] fctix5 packages and module update
Date: Mon, 18 Aug 2025 23:55:21 +0000
Message-ID: <417815.rc2283726020@nixpkgs.nixlore.dev>
In-Reply-To: <417815.patch.0729c916a2f7@nixpkgs.nixlore.dev>
References: <417815@nixpkgs.nixlore.dev> <417815.patch.0729c916a2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417815#discussion_r2283726020
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix

`cmakeFlags` can be dropped, only supports qt6 now.
