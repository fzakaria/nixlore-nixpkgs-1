From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Sun, 30 Mar 2025 16:55:14 +0000
Message-ID: <394610.c2764646173@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-2764646173
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we just leave this out of some of the bootstrap?

Probably, that's what I meant when I said that it'll make the bootstrap more complicated.

> Or go with C++ or Rust or _something_. Hell, at least glib?

`rustc` depends on `curl`, `glib` has `.pc` files to patch. C++ is viable I guess.
