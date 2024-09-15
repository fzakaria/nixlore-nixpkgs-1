From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix regress tests after tzdata update
Date: Sun, 15 Sep 2024 15:10:53 +0000
Message-ID: <342026.c2351631816@nixpkgs.nixlore.dev>
In-Reply-To: <342026@nixpkgs.nixlore.dev>
References: <342026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342026#issuecomment-2351631816
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can't use `fetchpatch`'s `exclude` argument?

TIL. Much better, thanks.
