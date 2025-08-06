From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.27.2 -> 0.28.2
Date: Wed, 06 Aug 2025 19:24:16 +0000
Message-ID: <423375.r3093920573@nixpkgs.nixlore.dev>
In-Reply-To: <423375@nixpkgs.nixlore.dev>
References: <423375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423375#pullrequestreview-3093920573
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All build failures above [0.25.5 -> 0.25.6](https://github.com/NixOS/nixpkgs/pull/423375#issue-3210864590) seems to come from deno dependencies.
Deno rebuilds on GHA fails with `rustc-LLVM ERROR: IO failure on output stream: No space left on device` on my end. Therefore, dependent packages also fails to build.

The esbuild dependency seems added only for checkPhase. https://github.com/NixOS/nixpkgs/pull/416177

Reviewed-by: kachick <kachick@users.noreply.github.com>
