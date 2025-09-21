From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zathura: Doesn't open pdf files.
Date: Sun, 21 Sep 2025 04:13:05 +0000
Message-ID: <406988.c3315486348@nixpkgs.nixlore.dev>
In-Reply-To: <406988@nixpkgs.nixlore.dev>
References: <406988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406988#issuecomment-3315486348
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am.

nixos-version: 25.11.20250918.0147c2f (Xantusia)

zathura --version
zathura 0.5.12
girara 0.4.5 (runtime: 0.4.5)
(plugin) djvu (0.2.10) (/nix/store/zjxmlgmx75431g0kszni12ds99872zdp-zathura-with-plugins-0.5.12/lib/zathura/libdjvu.so)
(plugin) pdf-mupdf (0.4.4) (/nix/store/zjxmlgmx75431g0kszni12ds99872zdp-zathura-with-plugins-0.5.12/lib/zathura/libpdf-mupdf.so)
(plugin) ps (0.2.8) (/nix/store/zjxmlgmx75431g0kszni12ds99872zdp-zathura-with-plugins-0.5.12/lib/zathura/libps.so)
(plugin) cb (0.1.11) (/nix/store/zjxmlgmx75431g0kszni12ds99872zdp-zathura-with-plugins-0.5.12/lib/zathura/libcb.so)

/run/current-system/sw/bin/zathura --version
zathura 0.5.12
girara 0.4.5 (runtime: 0.4.5)

So profile version works, system version does not.
