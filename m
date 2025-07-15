From: "TomJGooding" <TomJGooding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Tue, 15 Jul 2025 21:43:18 +0000
Message-ID: <425335.c3075825359@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3075825359
X-GitHub-Login: TomJGooding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All that needs to happen is that textual does a small adjustment to 1-2 lines of their code due to a breaking change in the `py-tree-sitter` API, and then everything _should_ be fine.

Nope. You're expecting Python packages install their dependencies from GitHub rather than PyPI. That isn't how this works.
