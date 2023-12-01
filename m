From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bob (neovim)
Date: Fri, 01 Dec 2023 22:21:55 +0000
Message-ID: <271480.c1836858691@nixpkgs.nixlore.dev>
In-Reply-To: <271480@nixpkgs.nixlore.dev>
References: <271480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271480#issuecomment-1836858691
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the lock file wasn't updated on a while, I opened a PR:

https://github.com/neovim/neovim/pull/26355

You can test it with my fork:

```
nix run 'github:jlesquembre/neovim?dir=contrib' -- --version
```
