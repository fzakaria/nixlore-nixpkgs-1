From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Sun, 10 Nov 2024 17:12:26 +0000
Message-ID: <353490.c2466813189@nixpkgs.nixlore.dev>
In-Reply-To: <353490@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#issuecomment-2466813189
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think some editors don’t work properly with shebangs and no file extensions, which is a factor we should probably consider.

True. Especially with the more complex nix-shell shebang, which only references bash on the second line. Actually.. happens for me, too :).

So.. all bash = `.bash` then, but still a "no .sh" check?
