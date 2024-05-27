From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-spectre: fix `spectre_oxi` build on darwin
Date: Mon, 27 May 2024 13:55:10 +0000
Message-ID: <314639.c2133538072@nixpkgs.nixlore.dev>
In-Reply-To: <314639@nixpkgs.nixlore.dev>
References: <314639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314639#issuecomment-2133538072
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't our rust infra already read the config.toml?

Apparently not, because `nvim-spectre` itself doesn't have those in the `.cargo/config.toml`, and the dependency's configs don't seem to get "passed on".

I've opened https://github.com/nvim-pack/nvim-spectre/pull/237 to address the issue over there rather than repeating the flags in nixpkgs.
