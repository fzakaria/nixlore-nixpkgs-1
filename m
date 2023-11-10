From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Add toplevel jobs for all ghc versions
Date: Fri, 10 Nov 2023 15:12:43 +0000
Message-ID: <266682.c1805912555@nixpkgs.nixlore.dev>
In-Reply-To: <266682@nixpkgs.nixlore.dev>
References: <266682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266682#issuecomment-1805912555
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how `supportedGhcVersions` is implemented, but I assume the expensive part of a combined expression like `haskell-language-server.override { supportedGhcVersions = [ "92" "94" "96" ]; }` will be cached as well, right?
