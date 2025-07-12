From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: allow Frigate service nginx backend to listen on a different IP/port
Date: Sat, 12 Jul 2025 21:35:18 +0000
Message-ID: <424681.c3066065960@nixpkgs.nixlore.dev>
In-Reply-To: <424681@nixpkgs.nixlore.dev>
References: <424681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424681#issuecomment-3066065960
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to do this on my own local fork, frigate breaks. :/

Damn, is frigate listening to its own internal components via loopback in particular? It might not _actually_ be feasible to even do this, then.
