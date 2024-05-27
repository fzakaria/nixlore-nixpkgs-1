From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-spectre: fix `spectre_oxi` build on darwin
Date: Mon, 27 May 2024 11:12:41 +0000
Message-ID: <314639.c2133250399@nixpkgs.nixlore.dev>
In-Reply-To: <314639@nixpkgs.nixlore.dev>
References: <314639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314639#issuecomment-2133250399
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's  brittle, next time oxi changes their flags, it will break again. Doesn't our rust infra already read the config.toml ? or pass a path to the config.toml instead ?
