From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codecompanion-nvim: init at 2024-11-24
Date: Mon, 25 Nov 2024 09:23:20 +0000
Message-ID: <358913.r2457799663@nixpkgs.nixlore.dev>
In-Reply-To: <358913@nixpkgs.nixlore.dev>
References: <358913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358913#pullrequestreview-2457799663
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

>  Although nvim-treesitter being listed as a required dependency, the module can be imported without it, so I didn't include it.

We should still add it as a dependency, in the future, author might make it a true required dependency. Though `nvimRequireCheck` will catch it so LGTM

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
