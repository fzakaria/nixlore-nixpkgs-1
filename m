From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium,google-chrome: download view on non-NixOS Linux causes crash
Date: Fri, 25 Jul 2025 21:51:30 +0000
Message-ID: <413500.c3120473815@nixpkgs.nixlore.dev>
In-Reply-To: <413500@nixpkgs.nixlore.dev>
References: <413500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413500#issuecomment-3120473815
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `gtk.iconTheme = { package = pkgs.papirus-icon-theme; name = "Papirus-Dark"; };` from home manager config fixes the crash for me (icon also shows up correctly)
