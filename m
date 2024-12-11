From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx-greemdev: init at 1.2.76
Date: Wed, 11 Dec 2024 15:08:23 +0000
Message-ID: <353897.c2536263086@nixpkgs.nixlore.dev>
In-Reply-To: <353897@nixpkgs.nixlore.dev>
References: <353897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353897#issuecomment-2536263086
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine with XWayland.

But it won't start if `SDL_VIDEODRIVER` is set to `wayland` (Ryujinx does not support Wayland).
You may consider forcing `SDL_VIDEODRIVER` to `x11` (this is what the current `ryujinx` package do) to prevent that.
