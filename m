From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BlackBox Terminal doesn't seems to support Sixel
Date: Thu, 09 May 2024 03:03:31 +0000
Message-ID: <310193.c2101848572@nixpkgs.nixlore.dev>
In-Reply-To: <310193@nixpkgs.nixlore.dev>
References: <310193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310193#issuecomment-2101848572
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.arewesixelyet.com/#black-box

Basically Blackbox [uses GNOME VTE](https://gitlab.gnome.org/raggesilver/blackbox/-/wikis/FAQ#will-black-box-ever-support-font-ligatures-or-custom-escape-sequences) and [VTE doesn't support it](https://gitlab.gnome.org/GNOME/vte/-/issues/253). That's not really a bug, just a missing feature, and you'll have to follow upstream.
