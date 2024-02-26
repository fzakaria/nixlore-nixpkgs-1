From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: add native pipewire sound output
Date: Mon, 26 Feb 2024 20:47:26 +0000
Message-ID: <288843.c1965238866@nixpkgs.nixlore.dev>
In-Reply-To: <288843@nixpkgs.nixlore.dev>
References: <288843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288843#issuecomment-1965238866
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you use pipewire as sound server, kodi should use the native protocol.

I am and it doesn’t - not on its own at least.

> You can see that in parentheses behind the listed sinks in settings -> system -> audio.

I get the pulseaudio backend.

> You can also force a specific backend with the KODI_AE_SINK env variable

Setting `KODI_AE_SINK=PIPEWIRE` makes kodi see the pipewire backend, so there’s something strange going on with the auto-detection.

I’ll open an issue as the PR isn’t the right place for this - my apologies.
