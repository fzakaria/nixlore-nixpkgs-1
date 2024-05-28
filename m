From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] Revert "nixos/steam: add option fontPackages"
Date: Tue, 28 May 2024 02:47:46 +0000
Message-ID: <315120.c2134260240@nixpkgs.nixlore.dev>
In-Reply-To: <315120@nixpkgs.nixlore.dev>
References: <315120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315120#issuecomment-2134260240
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The concern I had was that we aren't still confident on the type even on the new PR. And stable really should be stable.

If someone on 24.05 wants to put `config.fonts.packages` in the `extraPackages` option, nothing stops them, as I left that option still available.
