From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: add native pipewire sound output
Date: Mon, 26 Feb 2024 18:19:10 +0000
Message-ID: <288843.c1964827433@nixpkgs.nixlore.dev>
In-Reply-To: <288843@nixpkgs.nixlore.dev>
References: <288843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288843#issuecomment-1964827433
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kodi auto-detects different protocols. Roughly pipewire -> pulse -> alsa. If you use pipewire as sound server, kodi should use the native protocol. You can see that in parentheses behind the listed sinks in settings -> system -> audio. You can also force a specific backend with the KODI_AE_SINK env variable (generally auto-detect should be sufficient).

Edit: the priority in Kodi 20 is different, namely pulse > pipewire > ...
