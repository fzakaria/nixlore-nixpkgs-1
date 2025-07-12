From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: allow Frigate service nginx backend to listen on a different IP/port
Date: Sat, 12 Jul 2025 22:17:55 +0000
Message-ID: <424681.c3066118566@nixpkgs.nixlore.dev>
In-Reply-To: <424681@nixpkgs.nixlore.dev>
References: <424681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424681#issuecomment-3066118566
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry about misunderstanding that. I haven't used nginx in many years now.

Reverse proxy the API backend? It needs to be accessed by internal services, and I don't fancy increasing my attack surface needlessly. I'll just do some iptables faff to internal NAT it to the right place.
