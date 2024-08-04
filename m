From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betterbird not minimizing to system tray
Date: Sun, 04 Aug 2024 21:39:59 +0000
Message-ID: <268383.c2267717520@nixpkgs.nixlore.dev>
In-Reply-To: <268383@nixpkgs.nixlore.dev>
References: <268383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268383#issuecomment-2267717520
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using wayland? If so, minimize to tray isn't supported, see https://github.com/Betterbird/thunderbird-patches/issues/279.

Try forcing X11 with `MOZ_ENABLE_WAYLAND=0 betterbird` and seeing if that changes anything.
