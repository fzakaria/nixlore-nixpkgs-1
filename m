From: "x71c9" <x71c9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add maintainer x71c9
Date: Sun, 29 Jun 2025 20:40:33 +0000
Message-ID: <421031.c3017085916@nixpkgs.nixlore.dev>
In-Reply-To: <421031@nixpkgs.nixlore.dev>
References: <421031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421031#issuecomment-3017085916
X-GitHub-Login: x71c9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. In the `maintainers/README.md`

---

"How to become a maintainer

We encourage people who care about a package to assign themselves as a maintainer. Commit access to the Nixpkgs repository is not required for that.

In order to do so, add yourself to the maintainer-list.nix, and then to the desired package's meta.maintainers list, and send a PR with the changes.

If you're adding yourself as a maintainer as part of another PR (in which you become a maintainer of a package, for example), make your change to maintainer-list.nix in a separate commit titled maintainers: add <name>."

---

I guess you can read it like: "If you are not adding yourself as part of another PR, make a PR for adding yourself."

Or at least that is how I read it first. Right now it seems just not that clear to me.

Anyway at the end I made as you suggested and make a separate commit from my first PR of my first package here

https://github.com/NixOS/nixpkgs/pull/420955
