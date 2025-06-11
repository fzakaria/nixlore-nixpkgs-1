From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-instrument: build using GHC 9.4
Date: Wed, 11 Jun 2025 17:08:02 +0000
Message-ID: <413234.c2963575564@nixpkgs.nixlore.dev>
In-Reply-To: <413234@nixpkgs.nixlore.dev>
References: <413234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413234#issuecomment-2963575564
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While `elm-coverage` specifies recent enough elm and elm-test, somehow the `generate-node-packages.sh` script doesn't resolve to those versions for it, but instead to much older versions. I have no idea why that happens. But this causes elmi-to-json to stick around, even after updating the node packages.
