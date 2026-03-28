From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: Explain how to add to the default list
Date: Sat, 28 Mar 2026 13:08:24 +0000
Message-ID: <375079.c4148048659@nixpkgs.nixlore.dev>
In-Reply-To: <375079@nixpkgs.nixlore.dev>
References: <375079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375079#issuecomment-4148048659
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like [this approach is now deprecated](https://github.com/l0b0/nixpkgs/blob/main/nixos/modules/config/i18n.nix#L167-L167):

> If you're trying to install additional locales not specified in `i18n.defaultLocale` or `i18n.extraLocaleSettings`, consider adding only those locales to `i18n.extraLocales`.
