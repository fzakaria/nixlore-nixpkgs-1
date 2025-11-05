From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 05 Nov 2025 16:12:36 +0000
Message-ID: <404187.c3492096508@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#issuecomment-3492096508
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's indeed an issue I've been facing too. My current solution has been to copy the reference `$out/share/suwayomi-server/server.conf` to `~/.local/share/Tachidesk/` after building. We could add a wrapper that does that automatically but I don't know if I'm a fan of that solution. The proper way for handling this would probably be upstream instead.

As for the "standard mode" using the module we'd probably have to specify the defaults ourselves according to the reference file.
