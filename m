From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Thu, 08 May 2025 08:14:37 +0000
Message-ID: <393386.c2862170148@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#issuecomment-2862170148
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Not to leave it without the answer completely) so far I have impression that some large games are more likely to crash when clicking through stuff quickly, so not close to reliable reproduction yet, sorry. Also, I have not yet found how much overriding is needed to bring segfaults to zero. I guess I should also check if the recent sdl2-compat bumps have improved things…
