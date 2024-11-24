From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zenity - Gdk-Message: 17:02:38.640: Error 71 (Protocol error) dispatching to Wayland display.
Date: Sun, 24 Nov 2024 22:29:18 +0000
Message-ID: <358827.c2496279010@nixpkgs.nixlore.dev>
In-Reply-To: <358827@nixpkgs.nixlore.dev>
References: <358827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358827#issuecomment-2496279010
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a minor data point: your command works for me on `sway` as is.

I suspect it's a problem in `gtk<->hyprland` interaction and not something `zenity` does explicitly. Worth reporting to `hyprland` upstream?

 /cc `hyprland` maintainers: @fufexan @johnrtitor @khaneliman @wozeparrot
