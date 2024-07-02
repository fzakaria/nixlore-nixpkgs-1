From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update on 2024-07-02
Date: Tue, 02 Jul 2024 14:52:11 +0000
Message-ID: <323990.c2203428677@nixpkgs.nixlore.dev>
In-Reply-To: <323990@nixpkgs.nixlore.dev>
References: <323990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323990#issuecomment-2203428677
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vimPlugins.nvim-treesitter.tests is failing

I suppose the parsers need to be updated.
nvim-treesitter maintains a lockfile where parsers are only updated if the queries don't break.
