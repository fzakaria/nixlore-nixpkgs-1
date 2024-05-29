From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: search for fonts in NixOS-specific paths
Date: Wed, 29 May 2024 19:12:30 +0000
Message-ID: <315048.c2138091860@nixpkgs.nixlore.dev>
In-Reply-To: <315048@nixpkgs.nixlore.dev>
References: <315048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315048#issuecomment-2138091860
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@suhr it's weird that `/run/current-system/sw/share/X11/fonts` doesn't exist on your system. what is the value of `fonts.packages` (run `nixos-option fonts.packages`)? what happens if you set `fonts.packages = [ pkgs.dejavu_fonts ]`?
