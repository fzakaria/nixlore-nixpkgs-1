From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-desktop-portal.service` started without required environment variables on login
Date: Sun, 07 Jan 2024 23:25:01 +0000
Message-ID: <279434.c1880213892@nixpkgs.nixlore.dev>
In-Reply-To: <279434@nixpkgs.nixlore.dev>
References: <279434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279434#issuecomment-1880213892
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is weird. GNOME should just work – the module sets the portals correctly:

https://github.com/NixOS/nixpkgs/blob/40830f825335d4f5400a5337e9139fe43113a69e/nixos/modules/services/x11/desktop-managers/gnome.nix#L348-L356

And the activation environment should be handled by session as well.
