From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jfsutils: not reproducible
Date: Mon, 08 Apr 2024 06:59:36 +0000
Message-ID: <276433.c2041998455@nixpkgs.nixlore.dev>
In-Reply-To: <276433@nixpkgs.nixlore.dev>
References: <276433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276433#issuecomment-2041998455
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @raboof what do you think about enabling dontStrip for jfsutils?

Interesting, normally you'd expect stripping to maybe remove nondeterminisms, not add them.

Does the package become much bigger by not stripping?

> it actually seems like a bug in binutils and llvm

perhaps we can file an upstream bug and link to that when we enable dontStrip?
