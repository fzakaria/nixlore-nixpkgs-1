From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0-nightly-2025-04-03 -> 0-nightly-2025-04-13
Date: Sun, 13 Apr 2025 22:43:54 +0000
Message-ID: <398290.c2800161161@nixpkgs.nixlore.dev>
In-Reply-To: <398290@nixpkgs.nixlore.dev>
References: <398290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398290#issuecomment-2800161161
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@normalcea:

> @jchv How's building on Darwin, is there any follow-up from the previous PR?

To be completely clear, Ruffle builds and runs completely fine on Darwin, it's just that it won't work with the sandbox enabled. Unfortunately, it seems like limitations in the Nix sandbox for Darwin are just expected at this point, and it isn't clear if this will be fixed. Users will have to set the sandbox to at least "relaxed" mode on Darwin until this can be resolved. Hopefully, some day, there will be a better sandbox solution, somehow.

(Also: some people claim that if you completely wipe out your Nix installation and re-install it, this error goes away, at least according to a comment in #385366. So honestly, I have absolutely no idea what's going on here.)
