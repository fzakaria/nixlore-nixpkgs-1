From: "jeremybernstein" <jeremybernstein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin-system-25.11: throws errors with latest nix-darwin
Date: Mon, 14 Jul 2025 06:44:06 +0000
Message-ID: <424291.c3068036093@nixpkgs.nixlore.dev>
In-Reply-To: <424291@nixpkgs.nixlore.dev>
References: <424291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424291#issuecomment-3068036093
X-GitHub-Login: jeremybernstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't want to be rude but why can this even happen? Every week or so I have a number of packages on arm darwin breaking out of nowhere when rebuilding my closure on my working device. It starts getting annoying...

I'm using this stuff fairly lightly, "just" as a package and home folder manager, for about 3 months now, and this is the first time I've run into something like this. Breakage happens, _and_ this took way too long to fix once the problem was discovered (by others, see PR link above). Hopefully some kind of test coverage/sanity checking can be introduced to prevent it in the future.

This appears to be fixed now, in any case.
