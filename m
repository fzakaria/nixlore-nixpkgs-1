From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.packages.ghc98.stack
Date: Mon, 29 Jul 2024 12:08:21 +0000
Message-ID: <330831.c2255758375@nixpkgs.nixlore.dev>
In-Reply-To: <330831@nixpkgs.nixlore.dev>
References: <330831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330831#issuecomment-2255758375
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stack` in nixpkgs generally isn't setup to be built with multiple compiler versions.  The top-level `stack` attribute is really the only one that is guaranteed(?) to be compiling.

`stack` is also one of the Haskell packages that doesn't matter what GHC version you build it with.  It should mostly work the same across compiler versions.

I'm going to go ahead and close this, but feel free to leave a message if you have a good reason for wanting to build `stack` with multiple compiler versions.  I'll re-open this issue and we can try to figure out the best way forward.
