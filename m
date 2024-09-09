From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: collate grammars
Date: Mon, 09 Sep 2024 22:36:22 +0000
Message-ID: <319233.c2339271761@nixpkgs.nixlore.dev>
In-Reply-To: <319233@nixpkgs.nixlore.dev>
References: <319233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319233#issuecomment-2339271761
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's possible to merge all the parsers into one plugin unless we change how vim plugin dependencies work in nixpkgs. Here is the reasoning behind when I initially split the different grammars into separate plugins: #201548, and for the same reason this PR breaks my (and probably @obreitwi 's as well) `nvim-treesitter.withAllGrammars` setup.
