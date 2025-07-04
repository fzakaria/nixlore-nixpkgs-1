From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: passthru outputBin as `bin`
Date: Fri, 04 Jul 2025 19:09:18 +0000
Message-ID: <418439.c3037084562@nixpkgs.nixlore.dev>
In-Reply-To: <418439@nixpkgs.nixlore.dev>
References: <418439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418439#issuecomment-3037084562
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about denying setting `meta.mainProgram` when `config.checkMeta=true` if `outputBin == "dev"`?

I think that's reasonable. Something in `dev` can't be the "main" thing of a package, according to all the previous discussion. It's only some "supporting" thing.
