From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: rename nvimSkipModule into nvimSkipModules
Date: Wed, 26 Mar 2025 14:34:07 +0000
Message-ID: <393379.c2754652207@nixpkgs.nixlore.dev>
In-Reply-To: <393379@nixpkgs.nixlore.dev>
References: <393379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393379#issuecomment-2754652207
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would have been cleverer to rename it at eval time to avoid a rebuild. I might change it later, anyone who feels like doing it feel free to push over the PR ^^''

I wouldn't worry about rebuilds, most of our `vimPlugins` aren't built on Hydra atm... curious about the number tagged here by actions. Haven't looked at the output 

EDIT: oh, I see. treesitter and some luaPackage vimPlugins

I agree it would be nicer to have a eval warning, too. Otherwise, the deprecation warning gets lost in the rebuild log
