From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Wed, 16 Jul 2025 19:42:35 +0000
Message-ID: <420888.c3080043283@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3080043283
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same goes for the tools: I don't think they have a place here unless someone needs them which I don't have any evidence of (people hacking on m1n1 are using Fedora Asahi Remix or other in-project distribution).

I've used them before but was easier to just use them in a nix-shell than packaging them. It would probably make more sense for them to be a separate package anyway, so don't think we need to think much about them in this PR.
