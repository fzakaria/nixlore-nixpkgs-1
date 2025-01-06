From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Mon, 06 Jan 2025 18:49:57 +0000
Message-ID: <371242.c2573709919@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2573709919
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t suppose you can ask the tests to create a smaller shared memory segment?

I tried and failed. The tests, too.

> My guess is Rosetta 2 weirdness (Hydra emulates `x86_64-darwin` on `aarch64-darwin`).

I'll probably just disable the tests for x86_64-darwin again. It's not that we had them enabled for long anyway, until recently the tests for darwin were not enabled at all for a long time. Seems like we only tested aarch64-darwin in #358248.
