From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 21:21:08 +0000
Message-ID: <414837.rc2134829931@nixpkgs.nixlore.dev>
In-Reply-To: <414837.patch.0722583b65a0@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.patch.0722583b65a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134829931
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/fixup.js b/pkgs/build-support/node/fetch-bun-deps/fixup.js
> @@ -0,0 +1,124 @@
> +#!/usr/bin/env node

Less of a suggestion, more of a question, why not use bun here for this instead of node, considering this is the bun package builder?
