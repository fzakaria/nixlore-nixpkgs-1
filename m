From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixpkgs.config.allowUnfree = true` noop after rebuild when `nix.channel.enable = false`
Date: Sun, 08 Dec 2024 14:07:11 +0000
Message-ID: <356209.c2526000440@nixpkgs.nixlore.dev>
In-Reply-To: <356209@nixpkgs.nixlore.dev>
References: <356209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356209#issuecomment-2526000440
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth thanks for the info. 

I think my mental model of nixpkgs was like that of a configurable repository, and that when NixOS is being built, you're baking that nixpkgs, with its config and package set(or the build instructions for) into the system itself. And therefore allow_unfree on/off just dictates what packages are allowed.

I'm just a few months into using nix/NixOS regularly, so there's definitely more I need to learn!

Thanks 👍🏻
