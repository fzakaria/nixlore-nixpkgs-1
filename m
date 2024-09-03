From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Tue, 03 Sep 2024 03:54:25 +0000
Message-ID: <339076.r2276351366@nixpkgs.nixlore.dev>
In-Reply-To: <339076@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#pullrequestreview-2276351366
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @BirdeeHub than `.meta.name` should be replaced by `lib.getName`. Other than this and the possible addition of warnings the PR looks good to me. I personally think `ln -sf` should be used to ensure the build always succeeds but I don't feel strongly about this.
