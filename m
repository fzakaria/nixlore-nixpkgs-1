From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addNuGetDeps: support loading JSON lockfiles
Date: Thu, 05 Dec 2024 20:16:03 +0000
Message-ID: <362182.c2521308017@nixpkgs.nixlore.dev>
In-Reply-To: <362182@nixpkgs.nixlore.dev>
References: <362182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362182#issuecomment-2521308017
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added some tests, but they're rather limited due to the lockfiles being empty. I'm open to suggestions for more robust test-cases.

Seems the tests didn't commit, so I'll re-push. Re-running them again locally has reminded me that TOML doesn't support toplevel arrays.

We can either drop toml support or have the array be under some key. Dropping support is probably best since we only really need json.
