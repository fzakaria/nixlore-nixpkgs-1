From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval check not catching certain eval errors
Date: Sat, 12 Apr 2025 18:11:17 +0000
Message-ID: <397184.c2798933754@nixpkgs.nixlore.dev>
In-Reply-To: <397184@nixpkgs.nixlore.dev>
References: <397184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-2798933754
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case it's not ideal, but I believe the same mechanism is used to hide unfree packages and packages not supported on the current architecture. Don't immediately have any good ideal for how to improve this.

There is code that specifically deals with unfree and broken packages:

https://github.com/NixOS/nixpkgs/blob/996e36a29102045f5afab2a1dea8908827e09a34/pkgs/top-level/release-outpaths.nix#L34-L59

Could this somehow be re-used?
