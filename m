From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: init at 2024-09-30
Date: Sun, 08 Sep 2024 12:08:50 +0000
Message-ID: <332758.c2336661675@nixpkgs.nixlore.dev>
In-Reply-To: <332758@nixpkgs.nixlore.dev>
References: <332758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332758#issuecomment-2336661675
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the http treesitter in nixpkgs is old or kulala-nvim has problem

Looks like a kulala problem. Though the plugin is in active development and enough time passed, I think if you update the PR everything will be fixed

> And adding treesitter into plugin dependencies is not a good solution.

Specifing `nvim-treesitter-parsers.http` in dependencies doesn't overwrite other grammars, so it is safe ig
