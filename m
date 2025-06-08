From: "0xdsqr" <0xdsqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 21:47:10 +0000
Message-ID: <414837.rc2134834737@nixpkgs.nixlore.dev>
In-Reply-To: <414837.rc2134829931@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.rc2134829931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134834737
X-GitHub-Login: 0xdsqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/fixup.js b/pkgs/build-support/node/fetch-bun-deps/fixup.js
> @@ -0,0 +1,124 @@
> +#!/usr/bin/env node

Yeah, this was the original plan, then i started facing issues, i wanted to get something working first.
