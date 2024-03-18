From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: Fix substituting to many `git` occurrences
Date: Mon, 18 Mar 2024 07:33:04 +0000
Message-ID: <296261.c2003102903@nixpkgs.nixlore.dev>
In-Reply-To: <296261@nixpkgs.nixlore.dev>
References: <296261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296261#issuecomment-2003102903
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wouldn't a more proper fix be using `makeWrapper`?

I may be misremembering, but I don't think that works for this, as it's a plugin that's sourced, rather than a script that's executed. (Compare `zsh-forgit`, where there's a script that can be wrapped, that's separate to the plugin file: https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/zsh/zsh-forgit/default.nix#L42-L44)
