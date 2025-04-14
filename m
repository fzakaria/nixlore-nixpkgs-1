From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.nautilus: leaks build date into metainfo
Date: Mon, 14 Apr 2025 14:41:52 +0000
Message-ID: <313164.c2801953735@nixpkgs.nixlore.dev>
In-Reply-To: <313164@nixpkgs.nixlore.dev>
References: <313164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313164#issuecomment-2801953735
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof Could you try this again? I think it's been [resolved](https://gitlab.gnome.org/GNOME/nautilus/-/blob/main/data/meson.build?ref_type=heads#L47)—I didn't see any differences when I tried.
