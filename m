From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Sat, 31 May 2025 07:27:37 +0000
Message-ID: <412102.c2924574738@nixpkgs.nixlore.dev>
In-Reply-To: <412102@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#issuecomment-2924574738
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have on my large and sprawling notebook "make NixOS manual just a package named `nixos-manual`" which would pull the same trick as I used in #311459 to bring it into the package set.

That's great, exactly what I was missing. In that case, we can proceed with this PR as-is then, see how it works with the nixpkgs manual and do the same for the nixos manual once it has become a package..

I will open a PR to add the release branches to the nixos-manual branch filter for now, though.
