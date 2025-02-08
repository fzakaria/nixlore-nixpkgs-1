From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: use `targetPlatform` to detect `pkgsLLVM`, unbreak with LLVM and musl
Date: Sat, 08 Feb 2025 14:47:47 +0000
Message-ID: <379632.c2645750124@nixpkgs.nixlore.dev>
In-Reply-To: <379632@nixpkgs.nixlore.dev>
References: <379632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379632#issuecomment-2645750124
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is sad to hear. The composition introduced in that PR was honestly a game changer in solving this problem

We probably found a way without touching NixOS and hopefully without lengthy deprecation phases.

Can you try this on top of #380342?
