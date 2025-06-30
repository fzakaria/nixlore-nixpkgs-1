From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Mon, 30 Jun 2025 21:10:39 +0000
Message-ID: <419604.c3020754055@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3020754055
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, this error message after every execution isn't too pretty

```
 > result/bin/opencode
24 |     "dist/extend.*",
         ^
warn: wildcard sideEffects are not supported yet, which means this package will be deoptimized
   at /nix/store/simnias8r4b22i81nc34ray96cyk792n-opencode-0.1.169-node-modules/node_modules/zod-openapi/package.json:24:5

```
