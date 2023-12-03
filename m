From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages.mixRelease: deterministic erlang builds
Date: Sun, 03 Dec 2023 14:00:15 +0000
Message-ID: <271288.c1837489023@nixpkgs.nixlore.dev>
In-Reply-To: <271288@nixpkgs.nixlore.dev>
References: <271288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271288#issuecomment-1837489023
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ive read his comment as
- we should have a boolean flag that controls it
- we can default to true, but we need to make sure all the erlang applications actually work.

I agree with both of these statements.
What if we default to true on unstable for a bit to get some feedback from people on unstable ? Its been really hard to gather feedback on erlang elixir packages. Im not sure who uses what at this point. So in the end trying to test everything ourselves might be difficult.
My rationale is that people on unstable know that it is unstable and if we do this now, we might have enough time and information to make a decision by the next stable release .
