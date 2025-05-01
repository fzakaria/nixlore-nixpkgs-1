From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Thu, 01 May 2025 22:27:56 +0000
Message-ID: <393386.c2845913935@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#issuecomment-2845913935
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, looks like RenPy triggers vague segfaults with sdl2-compat but works fine with SDL2_classic, so builds passing is not all…

feel free to pin it to `SDL2_classic` then! It was known `sdl2-compat` might not always be an adequate replacement. While upstream is trying to fix all the compatibility issues, we can pin. Ideally we wouldn't need `SDL2_classic` by 25.11, but for now it is around. `pygames` has similar-ish issues.
