From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic: if `$NIX_BUILD_SHELL` is not bash, setup failed by shopt
Date: Tue, 30 Sep 2025 21:11:52 +0000
Message-ID: <415487.c3353822803@nixpkgs.nixlore.dev>
In-Reply-To: <415487@nixpkgs.nixlore.dev>
References: <415487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415487#issuecomment-3353822803
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regardless, thank you for posting this since I've been bothered by this for a while.

~~I am not entirely sure how NIX_BUILD_SHELL is getting set.~~ never mind, I just noticed it's set in my shell configuration >.<

I think I did this before I discovered chisui/zsh-nix-shell without realizing it caused this, so it's my fault. I'll see if I can make an error message so this doesn't happen to anyone else in the future.
