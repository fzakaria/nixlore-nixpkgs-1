From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Fri, 21 Feb 2025 14:40:10 +0000
Message-ID: <371242.c2674727984@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2674727984
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, thanks a lot for the investigation.

> Should Nix clean this up?

I'd argue that ultimately, yes it should. For two reasons:

* if the build hangs for whatever reason and gets killed, it's up to Nix anyways to do this.
* the maintainers of each package doing something like this (granted, I don' tknow if anyone else is affected) would have to implement the cleanup themselves.
