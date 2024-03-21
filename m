From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split extension app out of gnome.gnome-shell
Date: Thu, 21 Mar 2024 22:25:09 +0000
Message-ID: <297847.c2013956904@nixpkgs.nixlore.dev>
In-Reply-To: <297847@nixpkgs.nixlore.dev>
References: <297847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297847#issuecomment-2013956904
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is part of `gnome.gnome-shell` itself, not `gnome.gnome-shell-extensions`.

It might be possible to build it separately, since it is a Meson subproject. Maybe someone can tackle that after we are done with GNOME 46.
