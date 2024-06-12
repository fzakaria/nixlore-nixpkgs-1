From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neotest-playwright: add telescope dependency
Date: Wed, 12 Jun 2024 12:56:42 +0000
Message-ID: <319314.c2162944372@nixpkgs.nixlore.dev>
In-Reply-To: <319314@nixpkgs.nixlore.dev>
References: <319314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319314#issuecomment-2162944372
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dont see telescope used in their demo, it seems to use the native neovim TUI vim.select ? Ain't that a convenience dependency ?

From the logs of the nixvim test suite, it seems necessary:
https://buildbot.nix-community.org/api/v2/logs/99776/raw_inline
