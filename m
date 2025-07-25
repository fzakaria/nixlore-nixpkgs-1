From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Fri, 25 Jul 2025 13:51:58 +0000
Message-ID: <425335.c3117902848@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3117902848
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Textual v5.0.0 has just been released which includes a fix for the tree-sitter breaking change.

Opened https://github.com/NixOS/nixpkgs/pull/428304, but we need to get #428030 merged first (and propagated to `master`...).
