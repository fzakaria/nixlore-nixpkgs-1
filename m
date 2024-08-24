From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: collate grammars
Date: Sat, 24 Aug 2024 13:59:38 +0000
Message-ID: <319233.r2258737854@nixpkgs.nixlore.dev>
In-Reply-To: <319233@nixpkgs.nixlore.dev>
References: <319233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319233#pullrequestreview-2258737854
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

True, sorry for my confusion and laziness in reading the code. If you use `passthru`, that explains why there are no rebuilds (`passthru` doesn't affect the out hash by design).

By just rebuilding my system using this PR, my startup time decreased from 100ms to 70-80ms.

LGTM! CC @teto

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
