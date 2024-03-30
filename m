From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix module options should no longer be lazily evaluated alongside a user's configuration.
Date: Sat, 30 Mar 2024 18:24:57 +0000
Message-ID: <297749.c2028428687@nixpkgs.nixlore.dev>
In-Reply-To: <297749@nixpkgs.nixlore.dev>
References: <297749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297749#issuecomment-2028428687
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey! I notice that [this](https://github.com/NixOS/nix/pull/10305) had been merged. Is there any way for me to take advantage of this in the way that the mentioned issue suggests?

It's the default behavior for the upcoming release. If you'd like to try it, one way to do so is the command `nix shell nix`. That puts you in a shell with a `nix` from the master branch. It's fairly low risk when you're using the daemon (ie on NixOS: when not running as root).
