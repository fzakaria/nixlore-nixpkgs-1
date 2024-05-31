From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-shell-extensions: patch `GTop` path for the builtin GNOME System Monitor extension
Date: Fri, 31 May 2024 08:34:41 +0000
Message-ID: <316000.c2141500543@nixpkgs.nixlore.dev>
In-Reply-To: <316000@nixpkgs.nixlore.dev>
References: <316000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316000#issuecomment-2141500543
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> > Do you know if the extensions in the gnome-shell-extensions are just a collection and copies of the original sources? Otherwise we could consider replace them within the build with our extension-builds instead of maintaining it twice (#316000)
> 
> Asked in matrix but cross-posting here to keep it visible ✌🏻

The extensions in `gnome.gnome-shell-extensions` are the ones in [this directory of this repo](https://gitlab.gnome.org/GNOME/gnome-shell-extensions/-/tree/gnome-46/extensions?ref_type=heads). Because they depend on this repo, they can be at different versions than their  `gnomeExtensions` counterparts. I think it would probably be a good idea to replace the `gnomeExtensions` counterparts of these extensions with the ones in `gnome.gnome-shell-extensions` to reduce redundancy, as long as `gnome.gnome-shell-extensions` is always kept up-to-date.
