From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: use `enableUnfree` in name + description
Date: Fri, 21 Jun 2024 19:05:52 +0000
Message-ID: <321405.c2183304819@nixpkgs.nixlore.dev>
In-Reply-To: <321405@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405#issuecomment-2183304819
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the new description to comply with https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

In particular:
- Be short, just one sentence.
- It should not refer to the package name.
- Not end with a period.

The description is now:
> Game mod installer, creator and manager, includes support for mods packaged in RAR files

Or:
> Game mod installer, creator and manager, use the unfree version if you need support for mods packaged in RAR files

I'm not a massive fan of following a list (_"installer, creator and manager"_, quoted from upstream's readme) with another comma, but the rules state one sentence.

I'm tempted to simplifying that part down to just _"Game mod manager"_, since we probably don't need to be as verbose as upstream here.
