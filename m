From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: 0.12.6 -> 0.15.0
Date: Fri, 04 Jul 2025 20:47:01 +0000
Message-ID: <407527.c3037220594@nixpkgs.nixlore.dev>
In-Reply-To: <407527@nixpkgs.nixlore.dev>
References: <407527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407527#issuecomment-3037220594
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just stop auto-updating this file. It makes no sense, because every postgresql extension that uses cargo-pgrx essentially needs to pin its version anyway. So this will be updated over time through the extensions that use it.

Unless, there is a use-case for using `cargo-pgrx` as a standalone tool? Not sure about that.
