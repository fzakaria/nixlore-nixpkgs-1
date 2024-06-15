From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcaselector: move makeWrapper to preFixup
Date: Sat, 15 Jun 2024 17:51:52 +0000
Message-ID: <320069.c2170423167@nixpkgs.nixlore.dev>
In-Reply-To: <320069@nixpkgs.nixlore.dev>
References: <320069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320069#issuecomment-2170423167
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would that not incur double wrapping?
> 
> No, why would it? Automatic wrapping is disabled, and you are wrapping manually.

Oh, you meant move the whole `makeWrapper` command from `installPhase` to fixup. I find that a bit odd for a fixup. I have force-pushed the changes.
