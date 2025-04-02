From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Wed, 02 Apr 2025 09:49:36 +0000
Message-ID: <393386.c2772035627@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#issuecomment-2772035627
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I threw SDL2 into https://github.com/LordGrimmauld/nix-check-deps/commit/7d8a0a542ae1a45a4ecd6635cb4ad4c7c6c2d54a to return the used headers by all direct reverse dependencies, and will then `grep SDL_syswm.h` through the resulting list of headers to get a list of things that break. I will post a termbin link once that is done (it takes a while because SDL2 has many direct reverse dependencies).
