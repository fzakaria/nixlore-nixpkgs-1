From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zotero:_7.0.8_=E2=86=92_7.0.10?=
Date: Fri, 29 Nov 2024 06:49:24 +0000
Message-ID: <359851.r2469201309@nixpkgs.nixlore.dev>
In-Reply-To: <359851@nixpkgs.nixlore.dev>
References: <359851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359851#pullrequestreview-2469201309
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built with `nix build github:samueltardieu/nixpkgs/b65739e061fbf58aed6ef6145685b154c65ddc97#zotero` and works for me; also fixes Better Bibtex's startup error `TypeError: Zotero.ItemTreeManager.registerColumn is not a function`.

The upstream issue is https://github.com/retorquere/zotero-better-bibtex/issues/3079.

Reviewed-by: stephen-huan <stephen-huan@users.noreply.github.com>
