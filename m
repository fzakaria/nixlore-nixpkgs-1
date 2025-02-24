From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 24 Feb 2025 20:42:36 +0000
Message-ID: <383165.c2679600627@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-2679600627
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably need to adjust the `isCross` condition for some cases like `ghcEnv` further down as well:

Did that...

... and also added commits to fix TemplateHaskell for all hadrian-based GHC versions in `pkgsStatic`.

Edit: Will fix the failing nixfmt CI after the first review.
