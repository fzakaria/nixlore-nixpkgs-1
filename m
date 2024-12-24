From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Tue, 24 Dec 2024 13:45:27 +0000
Message-ID: <355486.c2561146956@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2561146956
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run those commands and the error `git not found` is gone 💪🏻 . But now the shell fails to open `vim` when `git commit --amend` uses it. Or if I try to open `ipython` from `make` also it isn't able to. Has anyone faced the same issue? I ask here because it might be related.
I get an warning like:
> Vim: Warning: Output is not to a terminal

has anyone faced something similar? thanks 🙏🏻
