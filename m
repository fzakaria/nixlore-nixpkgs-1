From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: init
Date: Sat, 14 Dec 2024 18:53:17 +0000
Message-ID: <360771.c2543310688@nixpkgs.nixlore.dev>
In-Reply-To: <360771@nixpkgs.nixlore.dev>
References: <360771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360771#issuecomment-2543310688
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the PR is **just** the `replaceVarsWith`, is it able to target master?

Nope, see #357395, which caused a lot of darwin rebuilds, too. Since `replaceVars` is also changed here, this will cause the same. Also #357395 has not made its way to master, yet, so there would be a few annoying merge conflicts coming up.
