From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdk-pixbuf: enable other loaders, disable ani loader
Date: Sat, 04 May 2024 10:59:36 +0000
Message-ID: <308976.c2094120108@nixpkgs.nixlore.dev>
In-Reply-To: <308976@nixpkgs.nixlore.dev>
References: <308976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308976#issuecomment-2094120108
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aagh, I forgot about this. There is some more discussion in https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/merge_requests/169. They might end up splitting the other loaders to a separate package: https://gitlab.gnome.org/ebassi/gdk-pixbuf-extra

Generally, we aim to follow upstream and it is true that the others loaders have been unmaintained for years and there is quite a chance of more unnoticed security issues.

But the timing is pretty bad so we might need to merge this for 24.05 unless we manage to resolve the build issues individually.
