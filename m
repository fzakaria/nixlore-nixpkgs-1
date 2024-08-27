From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.consult-gh: 1.0-unstable-2024-08-11 -> 1.0-unstable-2024-08-24
Date: Tue, 27 Aug 2024 04:04:35 +0000
Message-ID: <337465.c2311526975@nixpkgs.nixlore.dev>
In-Reply-To: <337465@nixpkgs.nixlore.dev>
References: <337465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337465#issuecomment-2311526975
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though `nix build` succeeds, there are errors about missing `embark-consult` in the build log.  The error makes this package unusable if `embark-consult` is not installed in other means.

Setting `ignoreCompilationError = false;` is very helpful in this case because `nix build` will fail due to this error and then the error is caught by our CI.

related: https://github.com/NixOS/nixpkgs/issues/335442
