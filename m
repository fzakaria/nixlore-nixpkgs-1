From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.haskell-language-server: Correct dependency versions
Date: Mon, 26 Feb 2024 11:29:27 +0000
Message-ID: <290606.c1963922363@nixpkgs.nixlore.dev>
In-Reply-To: <290606@nixpkgs.nixlore.dev>
References: <290606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290606#issuecomment-1963922363
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl, thank you for looking into this.

1. In my opinion you don’t need to @ the person who opened the current haskell-updates PR every time you open a Haskell PR. The whole team get’s a review request anyway.
2. Since lsp and hls are relatively tightly coupled I generally override the global lsp version so that it matches hls. So I suggest replacing the extra-packages entries by a default-package-overrides entry. That will also make the Nix changes obsolete.
