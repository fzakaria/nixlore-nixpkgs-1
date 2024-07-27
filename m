From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs#kmail fails to launch -- The Email program encountered a fatal error and will terminate now. The error was: Unable to obtain agent type ''.
Date: Sat, 27 Jul 2024 22:14:04 +0000
Message-ID: <266565.c2254267774@nixpkgs.nixlore.dev>
In-Reply-To: <266565@nixpkgs.nixlore.dev>
References: <266565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266565#issuecomment-2254267774
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the swift backport, I was just about to ask whether I had missed a note or announcement on that.

To get the word out on this, it might make sense to add it to the docs or release notes. Technically this is now already part of 24.05, so the Uakari release notes can be an appropriate place; but at it is a delayed backport it also makes sense announcing this in the 24.11 release notes again.
