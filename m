From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: q2pro: fails to create SDL window
Date: Wed, 21 May 2025 18:07:07 +0000
Message-ID: <407056.c2898813423@nixpkgs.nixlore.dev>
In-Reply-To: <407056@nixpkgs.nixlore.dev>
References: <407056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407056#issuecomment-2898813423
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `q2pro` and `bzflag` specify `SDL_WINDOW_OPENGL` flag when creating windows, perhaps it's caused by #400427. Could you post the output with `SDL_LOGGING="*=verbose"` env variable set?

cc @NixOS/sdl
