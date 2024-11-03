From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix hardeningCFlags
Date: Sun, 03 Nov 2024 20:15:15 +0000
Message-ID: <340586.c2453563371@nixpkgs.nixlore.dev>
In-Reply-To: <340586@nixpkgs.nixlore.dev>
References: <340586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340586#issuecomment-2453563371
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think the variables used inside cc-wrapper were ever intended as an external interface

So given that the old `hardeningCFlags` is not set / used anymore, it probably wouldn't make a different to the status quo, to just remove this code outright instead of fixing it?

Anything that could have been broken that way is already broken for quite some time, I guess.

> but you may get better information about what's going on by using the `NIX_DEBUG` env var.

Didn't know about that, I will try.
