From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-require-check-hook: fix ignore directories
Date: Fri, 10 Jan 2025 09:53:49 +0000
Message-ID: <372551.r2542007580@nixpkgs.nixlore.dev>
In-Reply-To: <372551@nixpkgs.nixlore.dev>
References: <372551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372551#pullrequestreview-2542007580
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are regressions, later will post a nixpkgs-review result

For now, `build-by-path.sh` gave these failures on x86_64-linux:
- `vimplugin-neotest-gtest-2024-09-26`
- `vimplugin-neotest-minitest-2024-12-03`
- `vimplugin-neotest-rspec-2024-12-04`
- `vimplugin-nvim-java-test-2024-07-19`
- `vimplugin-nvim-test-2023-05-02`
- `vimplugin-rainbow-delimiters.nvim-2024-12-15`
- `vimplugin-typescript.nvim-2023-08-12`
- `vimplugin-conjure-2024-12-22`

EDIT: Nevermind, there is #372552
