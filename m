From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 09 Jul 2024 16:31:38 +0000
Message-ID: <325037.c2218146958@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#issuecomment-2218146958
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good. I think the "correct" approach depends on whether we want a faster or a more efficient solution: if we want fast, I can re-add the hardening options that I have missed, and that'd probably conclude the PR. Otherwise I'd need to open a PR to harden upstream service, hope they'll respond positively and wait for a decision to merge or request changes.

Frankly I am more comfortable pushing hardening options now and thinking about upstream later, though I do think that we should consider upstreaming our changes eventually - just not now. Thus I suggest choosing the fast route and re-hardening to service to address @mweinelt's concerns while vendoring the service. When or if the changes are pushed upstream, I will re-visit this service as removing the previously added changes would be a trivial change.
