From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: fix clipboard issue
Date: Sun, 28 Jan 2024 12:09:44 +0000
Message-ID: <284202.c1913574959@nixpkgs.nixlore.dev>
In-Reply-To: <284202@nixpkgs.nixlore.dev>
References: <284202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284202#issuecomment-1913574959
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is exactly how the package on other distros works

this aligns with common user expectations

> We should provide a standalone package that you just install and everything should work

this is a good goal when possible

> [here](https://github.com/NixOS/nixpkgs/blob/fd5ee6d9f52d234fb5eb2708e8652e4f460836c4/pkgs/tools/misc/license-cli/default.nix#L46) and [here](https://github.com/NixOS/nixpkgs/blob/fd5ee6d9f52d234fb5eb2708e8652e4f460836c4/pkgs/applications/networking/discordo/default.nix#L26).

This doesn't mean it's a good and accepted practice across nixpkgs. eg vim and neovim do not include clipboard utils, Probably because  wayland users wouldn't want to pull in xorg dependency and vice versa.

I think right now, this will be a negotiation between users and maintainers of each individual packages
