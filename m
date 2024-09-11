From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider using python3Full for home-assistant
Date: Wed, 11 Sep 2024 16:16:40 +0000
Message-ID: <341001.c2344103936@nixpkgs.nixlore.dev>
In-Reply-To: <341001@nixpkgs.nixlore.dev>
References: <341001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341001#issuecomment-2344103936
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency on bluez pulls in half the world, that in turn depends on `python3`, which makes including it by default a bit annoying:

- asciidoc
- audit
- autoPatchelfHook
- gtk-doc
- itstool
- libxml2
- libxslt
- meson
- ninja
- gobject-introspection
- re2c
- systemd/udev
- xorg
