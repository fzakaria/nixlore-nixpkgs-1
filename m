From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zenity - Gdk-Message: 17:02:38.640: Error 71 (Protocol error) dispatching to Wayland display.
Date: Sun, 24 Nov 2024 23:26:26 +0000
Message-ID: <358827.c2496322502@nixpkgs.nixlore.dev>
In-Reply-To: <358827@nixpkgs.nixlore.dev>
References: <358827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358827#issuecomment-2496322502
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check your Hyprland logs? There might be a clue on what's wrong. The output of running zenity with the env var `WAYLAND_DEBUG=1` would also help.
