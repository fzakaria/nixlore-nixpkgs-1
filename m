From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celestegame: init at 1.4.0.0{,+everest.5806}
Date: Tue, 27 May 2025 03:44:12 +0000
Message-ID: <371078.c2911008357@nixpkgs.nixlore.dev>
In-Reply-To: <371078@nixpkgs.nixlore.dev>
References: <371078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371078#issuecomment-2911008357
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use the `everest-bin` package, then you can use `steam-run ${gameDir}/Celeste` to launch Everest without any problem. However, if you use the `everest` package, then EverestSplash fails to launch because `SDL_CreateRenderer` returns a null pointer.

The same error was what made me decide to use an FHS env instead of autopatchelf. It is strange that the problem also happens with `steam-run` though.
