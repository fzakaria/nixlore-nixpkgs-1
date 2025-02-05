From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: use `targetPlatform` to detect `pkgsLLVM`, unbreak with LLVM and musl
Date: Wed, 05 Feb 2025 18:20:52 +0000
Message-ID: <379632.c2637692759@nixpkgs.nixlore.dev>
In-Reply-To: <379632@nixpkgs.nixlore.dev>
References: <379632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379632#issuecomment-2637692759
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heads up the requisite has been reverted in #379615. Hopefully it gets fixed and relanded before too long.

Unfortunately, it's impossible to land this soon, it requires a deprecation phase on the NixOS side which imho can't be avoided and can't be worked around. So.. don't hold you breath - I have put it on hold for me for now :(
