From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: restart mailman service on failure
Date: Fri, 20 Oct 2023 08:07:27 +0000
Message-ID: <261770.c1772274956@nixpkgs.nixlore.dev>
In-Reply-To: <261770@nixpkgs.nixlore.dev>
References: <261770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261770#issuecomment-1772274956
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having it not time out in the first place would indeed be better, however mailman only intermittently overruns the startup timeout in my setup, which makes it difficult to estimate a more appropriate timeout.

Sounds like something a bit bigger than the current one would be a good start, no?  Some multiple of it?
