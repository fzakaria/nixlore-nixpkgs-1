From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vimUtils.neovimRequireCheckHook:_fix_hook_by_ad?= =?utf-8?q?ding_plugin_dependenci=E2=80=A6?=
Date: Tue, 19 Mar 2024 10:20:42 +0000
Message-ID: <297054.c2006704500@nixpkgs.nixlore.dev>
In-Reply-To: <297054@nixpkgs.nixlore.dev>
References: <297054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297054#issuecomment-2006704500
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arf the conditional include doesn't work, I might as well put it in pkgs/applications/editors/vim/plugins/./build-vim-plugin.nix and check finalAttrs.finalPackage instead.
