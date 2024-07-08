From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Mon, 08 Jul 2024 16:10:20 +0000
Message-ID: <325074.c2214565828@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2214565828
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make sure:
I am full favorable of automation.

But the way it was going to be implemented here is not good.

Injecting a default updater in all packages is not good.
Injecting a default updater in all packages _by manipulating a core Nixpkgs functionality_ is not good.
Injecting _an external project_ as a default updater in all packages _by manipulating a core Nixpkgs functionality_ is not good.

--------------------------------------

**About another mildly-related incident**
Further, we had a serious problem before when someone tried to be smart (and full of sophistry) and forced a functionality over everyone: it broke eval because it assumed each and every package was "well-written".

https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1544933853

https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2028087406

Let's learn a bit with our mistakes.
