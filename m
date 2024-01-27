From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sat, 27 Jan 2024 00:40:54 +0000
Message-ID: <284135.c1912874361@nixpkgs.nixlore.dev>
In-Reply-To: <284135@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#issuecomment-1912874361
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mean that you wouldn't make the one for NixOS entries configurable?

Yes that is what I mean. I have to use the sort key to make the default generation be sorted first with the `boot-counting` feature enabled. I have documented why in https://github.com/NixOS/nixpkgs/pull/273062, but if you know of another solution I'm interested.

> I think that would be ok if the NixOS entries have a sort key somewhere in the middle of the alphabet so that people can easily sort other entries either before or after. 

After that PRs, nixos generations will have `sort-key` set to `default` or `non-default` but we can also prefix that with something like `nixos-default` and `nixos-non-default`, that way somebody can have other entries sorted before or after these ?
