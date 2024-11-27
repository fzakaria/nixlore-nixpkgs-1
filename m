From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Outdated {neo}vimPlugins
Date: Wed, 27 Nov 2024 05:54:41 +0000
Message-ID: <359498.c2502939148@nixpkgs.nixlore.dev>
In-Reply-To: <359498@nixpkgs.nixlore.dev>
References: <359498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359498#issuecomment-2502939148
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could double check these and see if they don't have a new version because they are abandoned, forked, just stable maintenance, etc.

Unlike Neovim, Vim has a pretty stable API, so it's not uncommon for Vimscript plugins that haven't been maintained in 10 years to still be useful.
We should definitely remove any larger Neovim plugins that aren't being maintained.
