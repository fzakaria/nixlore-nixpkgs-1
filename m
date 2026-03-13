From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: changing cache dir location away from nix store
Date: Fri, 13 Mar 2026 16:02:58 +0000
Message-ID: <416531.c4056217186@nixpkgs.nixlore.dev>
In-Reply-To: <416531@nixpkgs.nixlore.dev>
References: <416531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416531#issuecomment-4056217186
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `git bisect` this broke karakeep:
```
Running phase: installPhase
patching file apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js
Hunk #1 FAILED at 409.
1 out of 1 hunk FAILED -- saving rejects to file apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js.rej
```
