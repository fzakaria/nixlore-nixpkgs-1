From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build haskell-language-server for ghc912
Date: Sun, 06 Apr 2025 10:44:43 +0000
Message-ID: <396423.c2781357889@nixpkgs.nixlore.dev>
In-Reply-To: <396423@nixpkgs.nixlore.dev>
References: <396423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396423#issuecomment-2781357889
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Important thing is some kind of prefix: e.g.

haskell.packages.ghc912.haskell-language-server: Fix various dependencies.
