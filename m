From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Tue, 12 Mar 2024 01:25:11 +0000
Message-ID: <294988.c1989738487@nixpkgs.nixlore.dev>
In-Reply-To: <294988@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#issuecomment-1989738487
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> calling it an alternative doesn't seem right, isn't `by-name` the preferred way of doing things now?

`toPythonApplication` cals are currently inlined at `all-packages.nix`.

> BTW, why do we prefer `python3*Packages` over `python3*.pkgs` while we have to override it by overriding `python3*` and then access `python3*.pkgs`? After the adoption of this pattern, we'll need to do such kind of overriding often, and it's necessary to have a sensible way of overriding.

Splicing dark Magick.
