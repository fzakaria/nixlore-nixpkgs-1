From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add additional options for vikunja database, auth, and mailer
Date: Tue, 17 Jun 2025 17:39:37 +0000
Message-ID: <417597.r2936544224@nixpkgs.nixlore.dev>
In-Reply-To: <417597@nixpkgs.nixlore.dev>
References: <417597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417597#pullrequestreview-2936544224
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is intentionally not the style for modern NixOS modules. [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) specified the `.settings` option with freeform types. The intend behind this is mostly reducing maintenance burden. I'd suggest closing this, as it's a change in the wrong direction IMO. Thank you for contributing tho.

If you want an example how a config would look like, you can take a look on my config: https://forkspace.net/leona/nixfiles/-/blob/main/services/vikunja/default.nix?ref_type=heads#L17
