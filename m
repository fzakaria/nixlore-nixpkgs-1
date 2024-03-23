From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add meta.mainProgram to (almost) all packages with a single binary
Date: Sat, 23 Mar 2024 20:01:48 +0000
Message-ID: <297084.c2016589371@nixpkgs.nixlore.dev>
In-Reply-To: <297084@nixpkgs.nixlore.dev>
References: <297084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297084#issuecomment-2016589371
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tpwrules yes, that occurred to me as well — in the end, I didn't do anything about it, because I don't think that this is, as such, wrong? It might still enable nice things to have it there (be it for `nix run` or `lib.getExe`) and even if not, it shouldn't hurt to have that line there.

(wondering out loud for a bit: perhaps it would be useful to have a `meta.isLibrary`-kind of flag, to explicitly say "even if this does have a main program, that's not really the point of the package? But then, this would again mean a couple thousand lines added to `nixpkgs`, for unclear benefits)
