From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: move phpPackage default into option
Date: Wed, 23 Jul 2025 12:51:53 +0000
Message-ID: <423792.c3108019358@nixpkgs.nixlore.dev>
In-Reply-To: <423792@nixpkgs.nixlore.dev>
References: <423792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423792#issuecomment-3108019358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the idea to remove default/standard extensions that aren't needed? If so, what's the use-case behind this?

I was just looking through all the php's I have and what extensions they need. Nextcloud is probably the worst example as it almost needs all of them but other software like rss-bridge only needs a fraction of them.

Or maybe when you would want to apply a patch to php or optimize it with some options/flags then right now you have no way to get the php used by nextcloud and you need to keep the major/minor version in sync.

I know that adding extensions is possible via the other option but I want to change things one step deeper in the stack.
