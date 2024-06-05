From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: 73.2 -> 74.2
Date: Wed, 05 Jun 2024 04:37:50 +0000
Message-ID: <290509.c2148838762@nixpkgs.nixlore.dev>
In-Reply-To: <290509@nixpkgs.nixlore.dev>
References: <290509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290509#issuecomment-2148838762
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the failing ofborg builds failed due to a timeout trying to build llvm-16. Anything that could be done to address this?

`error: building of '/nix/store/03390naaq49frd957nhj31b61a33v8m9-llvm-16.0.6.drv^dev' from .drv file timed out after 3600 seconds`
