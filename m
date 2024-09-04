From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Wed, 04 Sep 2024 18:00:45 +0000
Message-ID: <339076.c2329672560@nixpkgs.nixlore.dev>
In-Reply-To: <339076@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#issuecomment-2329672560
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, if you really care about WHICH ones precisely get added, there is already `withPlugins` where you choose which you want, and also you can straight up add most of them to your startup plugins with no issue.

My hunch is the user of withAllGrammars really doesnt want to care that much. And the user who does care can absolutely still make sure they install the versions they want.

Im completely fine with `ln -sf` and also it is equally as predictable as the filtering proposed by this PR, because the order is determined by the list passed to concatStringsSep, which is the same list you are filtering on.
