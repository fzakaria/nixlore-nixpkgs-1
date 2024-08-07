From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Wed, 07 Aug 2024 02:30:21 +0000
Message-ID: <332733.c2272500036@nixpkgs.nixlore.dev>
In-Reply-To: <332733@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#issuecomment-2272500036
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda What do you mean? I just pass the argument to electron instead of pass to bilibili app itself. I work on wayland and fcitx5 can't work properly without `--enable-wayland-ime`

Currently I'm working on override like this: https://github.com/Bot-wxt1221/My-NixOS/blob/master/home/wxt/utils.nix

Other package even google-chrome do the same thing as well. I don't think that's unnecessary.

To be honest, shell wrapper do pass the argument. However, many of chromium based apps do include this.
