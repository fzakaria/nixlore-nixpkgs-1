From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adtool: unbreak it
Date: Wed, 31 Jan 2024 22:55:36 +0000
Message-ID: <278676.c1920127704@nixpkgs.nixlore.dev>
In-Reply-To: <278676@nixpkgs.nixlore.dev>
References: <278676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278676#issuecomment-1920127704
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Software that still works and is used by someone isn’t really dead IMHO despite the upstream development speed being slow (or not moving at all).

I hope no Windows XP user follows this thread.

> And again, there’s a huge difference between exposing software with known vulnerabilities to a wider audience when run as a network reachable service and using a client that uses a possibly vulnerable component.

For a distribution there's an expectation that we ship a secure package-set. This actively breaks this assumption and this would also set a problematic precedence for similar changes in the future. It's unfortunate enough that we had to keep e.g. python2 after its EOL for so long.

So to me this sounds like something that belongs to an unofficial overlay.
