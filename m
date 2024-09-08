From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.anything: remove custom logic for lists
Date: Sun, 08 Sep 2024 11:24:51 +0000
Message-ID: <340202.c2336648429@nixpkgs.nixlore.dev>
In-Reply-To: <340202@nixpkgs.nixlore.dev>
References: <340202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340202#issuecomment-2336648429
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Maybe this causes the breakage that people need to convince them to switch to accurate types? Or is that too cynical and chaotic?

`types.anything` is perfectly fine to use when somebody would've chosen `types.unspecified` instead, especially for personal use and in the future as a default type for `mkOption`. Yes more specific types are nice, but we don't need to be _that_ pragmatic, Nix is messy.

> I don’t see this as a breaking change since code that evaluated successfully before will still evaluate successfully with the same result after.

Yeah this. Yes the behavior changes, but I cannot imagine it actually _breaking_ anything. This is a small improvement to some, a breakage to none, my preference is really to just merge this and move on.
