From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Sun, 04 May 2025 09:18:58 +0000
Message-ID: <384838.c2849102853@nixpkgs.nixlore.dev>
In-Reply-To: <384838@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#issuecomment-2849102853
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg says it's a simple timeout, which is understandable, this project already takes a long time to build, and now I enabled tests as well.
I tested both Darwin platforms (via Rosetta) with `sandbox = relaxed` (that's why I added `__darwinAllowLocalNetworking = true;` to the derivation in this PR)
