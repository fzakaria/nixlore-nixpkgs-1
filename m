From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarok: 2.9.71 -> 3.0.0
Date: Sat, 18 May 2024 07:27:07 +0000
Message-ID: <312550.c2118676755@nixpkgs.nixlore.dev>
In-Reply-To: <312550@nixpkgs.nixlore.dev>
References: <312550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312550#issuecomment-2118676755
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this. Couple of things:

1. `rec` -> finalAttrs
2. `mkDerivation` -> `stdenv.mkDerivation`
