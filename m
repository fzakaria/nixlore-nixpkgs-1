From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: 2.32.54 -> 2.32.56
Date: Mon, 05 May 2025 05:58:25 +0000
Message-ID: <404288.c2849984349@nixpkgs.nixlore.dev>
In-Reply-To: <404288@nixpkgs.nixlore.dev>
References: <404288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404288#issuecomment-2849984349
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it depends on `SDL3` update I have locally:

```
sdl2-compat> /build/source/src/sdl2_compat.c: In function 'Event3to2':
sdl2-compat> /build/source/src/sdl2_compat.c:2339:37: error: 'SDL_MouseWheelEvent' has no member named 'integer_x'
sdl2-compat>  2339 |             wheel->x = event3->wheel.integer_x;
sdl2-compat>       |                                     ^
sdl2-compat> /build/source/src/sdl2_compat.c:2340:37: error: 'SDL_MouseWheelEvent' has no member named 'integer_y'
sdl2-compat>  2340 |             wheel->y = event3->wheel.integer_y;
sdl2-compat>       |                                     ^
```

Converting to draft.
