From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: workaround for duplicate grammars
Date: Sat, 07 Sep 2024 21:35:50 +0000
Message-ID: <339589.c2336458577@nixpkgs.nixlore.dev>
In-Reply-To: <339589@nixpkgs.nixlore.dev>
References: <339589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339589#issuecomment-2336458577
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue fixed by this PR was a build time issue, and it just removes duplicates rather than failing the build on duplicates. I would be very surprised if this error came from this PR. Your error looks like an issue with load order at startup, something this PR didn't change.
