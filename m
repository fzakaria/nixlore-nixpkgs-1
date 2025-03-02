From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/dendrite:_rename_settings.sync=5Fapi.sear?= =?utf-8?q?ch.enable_option_to_sett=E2=80=A6?=
Date: Sun, 02 Mar 2025 14:50:12 +0000
Message-ID: <386393.c2692766602@nixpkgs.nixlore.dev>
In-Reply-To: <386393@nixpkgs.nixlore.dev>
References: <386393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386393#issuecomment-2692766602
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/386340

For reviewer: `mkRenamedOptionModule` does not work for freeform settings, see https://github.com/NixOS/nixpkgs/issues/242288
