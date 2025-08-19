From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] fctix5 packages and module update
Date: Tue, 19 Aug 2025 00:02:08 +0000
Message-ID: <417815.rc2283736157@nixpkgs.nixlore.dev>
In-Reply-To: <417815.patch.1bea7d2965d4@nixpkgs.nixlore.dev>
References: <417815@nixpkgs.nixlore.dev> <417815.patch.1bea7d2965d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417815#discussion_r2283736157
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix

`USE_QT6` can be dropped from `cmakeFlags`
