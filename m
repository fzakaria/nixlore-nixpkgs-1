From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.haskell-language-server: Correct dependency versions
Date: Tue, 27 Feb 2024 23:39:51 +0000
Message-ID: <290606.c1967917166@nixpkgs.nixlore.dev>
In-Reply-To: <290606@nixpkgs.nixlore.dev>
References: <290606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290606#issuecomment-1967917166
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. In my opinion you don’t need to @ the person who opened the current haskell-updates PR every time you open a Haskell PR.

OK, fair enough. :+1:

> 2. I suggest replacing the extra-packages entries by a default-package-overrides entry. That will also make the Nix changes obsolete.

Ahh I get it now. Fixed and pushed.

Thanks @maralorn.
