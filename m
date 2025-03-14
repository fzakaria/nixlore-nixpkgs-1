From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Mar 2025 13:49:44 +0000
Message-ID: <380691.c2724767286@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-2724767286
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, feature completeness. I don’t want to replace a working updater that I use all the time with something that does less. There’s no rush to merge. We can take our time and do it right.

What features are you talking about specifically? The library is designed to be simplistic and general-purpose

If you're talking about nvim-treesitter updater, I don't want to overcomplicate this PR. It is big enough, and I will rewrite other updaters that use `pluginupdate.py` in subsequent PRs
