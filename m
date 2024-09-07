From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Sat, 07 Sep 2024 01:48:19 +0000
Message-ID: <330595.c2334994459@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2334994459
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like the old music, "it was always burning". Even that strange problem of not being able to use arbitrary strings in `version` is too mysterious.
If I would guess, it is because usually recipes are more precise *and* they are suitable for building from pristine sources.

More to the point, my first question would be: how exactly the custom `manual-packages` can be built by `elpaBuild`?
