From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-wallet-core: correct broken condition
Date: Fri, 16 May 2025 06:29:20 +0000
Message-ID: <407498.c2885768403@nixpkgs.nixlore.dev>
In-Reply-To: <407498@nixpkgs.nixlore.dev>
References: <407498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407498#issuecomment-2885768403
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous condition lines up with the configurePlatforms definition. (Which directly influences the --build / --host flags)

https://github.com/NixOS/nixpkgs/blob/7154e12127dbb6b5fccb619c3c7e8b5f4ea0b81f/pkgs/stdenv/generic/make-derivation.nix#L282-L287
