From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: don't break code signing on macOS
Date: Sat, 31 May 2025 05:46:09 +0000
Message-ID: <410404.c2924390490@nixpkgs.nixlore.dev>
In-Reply-To: <410404@nixpkgs.nixlore.dev>
References: <410404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410404#issuecomment-2924390490
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you launching Firefox?

I'm copying `pkgs.firefox-bin-unwrapped` to `/Applications` and launching it through Spotlight

https://github.com/Enzime/dotfiles-nix/blob/c24cf1ce51084a2372c0c2ed9bfac6c5bbd4beed/modules/firefox.nix#L3-L25

I don't have `.firefox-old` at all
