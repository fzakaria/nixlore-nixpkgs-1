From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Mon, 04 Aug 2025 18:20:11 +0000
Message-ID: <422331.c3151892394@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-3151892394
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If both KDE, Gnome and other compositors are affected whatever causing this has to be in systemd or NixOS specific.
My guess is that this has something to do with `systemd-vconsole-setup`, since @ruffsl says the issue was triggered by a `nixos-rebuild switch`.
