From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Mon, 15 Jul 2024 08:58:24 +0000
Message-ID: <323866.c2228010543@nixpkgs.nixlore.dev>
In-Reply-To: <323866@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#issuecomment-2228010543
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gracicot: added a `vcpkg-tool-unwrapped` attribute in top-level.

I've added a piece of documentation that will end up in the nixpkgs manual. Built with `nix build .#htmlDocs.nixpkgsManual.x86_64-linux` and verified that the formatting looks sane (but I'd like some verification that the content is reasonable as well)

I can't think of any more changes that I'd like to do before merging this, so I'll undraft the PR. Happy if I could get some more reviews :)
