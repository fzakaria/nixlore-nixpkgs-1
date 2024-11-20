From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Wed, 20 Nov 2024 22:33:59 +0000
Message-ID: <357687.c2489671996@nixpkgs.nixlore.dev>
In-Reply-To: <357687@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#issuecomment-2489671996
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume `haskell-packages.nix` here is generated code? I would really prefer to avoid doing this in a way that involves copy‐pasting rather than just adding the extra Pandoc version to the Haskell package set (if possible). cc @NixOS/haskell
