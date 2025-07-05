From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-occ no longer works with envvars
Date: Sat, 05 Jul 2025 10:38:52 +0000
Message-ID: <412675.c3038732186@nixpkgs.nixlore.dev>
In-Reply-To: <412675@nixpkgs.nixlore.dev>
References: <412675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412675#issuecomment-3038732186
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@provokateurin convinced me with the reasoning given in #418378: I think this is a desirable goal and making an exception for secrets is OK for me.

I suggest the following approach:

* in #422639 I'll document the **current** state of the `nextcloud-occ`, i.e. no env vars are supported
* Apply the diff @networkException provided (and update the manual to make clear that we're __only__ doing this for the password options).

If somebody is up for the second step, that'd be appreciated. Otherwise I may get to it sooner or later.
