From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: default to lets encrypt production URL instead of null, mention lets encrypt staging URI
Date: Mon, 03 Jun 2024 08:37:05 +0000
Message-ID: <270221.c2144614920@nixpkgs.nixlore.dev>
In-Reply-To: <270221@nixpkgs.nixlore.dev>
References: <270221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270221#issuecomment-2144614920
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I doubt that anyone has a strong ownership over such widely used and shared modules.

Actually there is a team for this; as marked by the `meta.maintainers` field:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.nix#L1034

There is also @NixOS/acme  team in GitHub. I'm wondering if we need more automation to make these kind of things more clear?

Does the assigning review automatically automation not work for NixOS code but only for nixpkgs code?
