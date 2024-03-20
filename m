From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: prefer chez 10 over chez-racket
Date: Wed, 20 Mar 2024 12:57:08 +0000
Message-ID: <297348.c2009508107@nixpkgs.nixlore.dev>
In-Reply-To: <297348@nixpkgs.nixlore.dev>
References: <297348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297348#issuecomment-2009508107
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 297348` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- idris2 (idris2Packages.idris2)

I'm slightly confused as to why on `aarch64-linux` `nixpkgs-review` didn't try to rebuild the LSP package, but I'm not concerned that the LSP package wouldn't build given it doesn't directly need Scheme to build.
