From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use src.name in sourceRoot
Date: Fri, 09 Aug 2024 03:55:53 +0000
Message-ID: <331770.c2277095358@nixpkgs.nixlore.dev>
In-Reply-To: <331770@nixpkgs.nixlore.dev>
References: <331770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331770#issuecomment-2277095358
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t feel great about introducing more `rec`

I would frame that as a problem of builders that don't support `finalAttrs`, or expressions that weren't written around that, IMO this PR is merely exposing that. And ofc hardcoding `source/` is objectively wrong
