From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Mon, 19 May 2025 16:34:53 +0000
Message-ID: <400351.c2891635023@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2891635023
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we do `allowVariants` for 25.05, and no `allowVariants` for 25.11?

As said earlier, I'm not a big fan of introducing it now, if we already have the intent to remove it again.

But to be clear: I am **not** blocking this PR, otherwise I would have "Requested Changes". So if the three of you agree with the current approach (and it looks like this, given the two approvals), then you might still want to go ahead with it in this form. I think I have voiced all my concerns :D
