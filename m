From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: fix replaceVars with placeholder
Date: Sat, 25 Jan 2025 18:00:37 +0000
Message-ID: <376728.c2614048883@nixpkgs.nixlore.dev>
In-Reply-To: <376728@nixpkgs.nixlore.dev>
References: <376728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376728#issuecomment-2614048883
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't think of a way to make it better yet.

My idea would be to upstream the [ast-grep based linting rule](https://github.com/technowledgy/refactor-tractor/blob/main/rules/no-broken-replace-vars.yml) that found this to nixpkgs CI eventually.

If we can't soften the edge, we can at least put up a warning sign.
