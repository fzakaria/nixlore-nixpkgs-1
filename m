From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avahi: remove config.avahi
Date: Tue, 03 Sep 2024 21:22:50 +0000
Message-ID: <339339.c2327460020@nixpkgs.nixlore.dev>
In-Reply-To: <339339@nixpkgs.nixlore.dev>
References: <339339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339339#issuecomment-2327460020
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this would break `config.avahi.gtk3Support = false;`. Do we care?

It would also break:

- [ ] `config.avahi.dbus = pkgs.dbus.override { patches = [ ./crazy-stuff.patch ]; }`
- [ ] `config.avahi.expat = ...`
- [ ] `config.avahi.fetchpatch = ...`
- [ ] `config.avahi.fetchurl = ...`
- [ ] `config.avahi.gettext = ...`
- [ ] `config.avahi.glib = ...`
- [ ] `config.avahi.gtk3 = ...`
- [ ] `config.avahi.lib = ...`
- [ ] `config.avahi.libdaemon = ...`
- [ ] `config.avahi.libevent = ...`
- [ ] `config.avahi.libiconv = ...`
- [ ] `config.avahi.libpcap = ...`
- [ ] `config.avahi.nixosTests = ...`
- [ ] `config.avahi.pkg-config = ...`
- [ ] `config.avahi.python = ...`
- [ ] `config.avahi.qt5 = ...`
- [ ] `config.avahi.qt5Support = boolean-expr`
- [ ] `config.avahi.stdenv = ...`
- [ ] `config.avahi.withLibdnssdCompat = boolean-exp`
- [ ] `config.avahi.withPython = boolean-expr`

I do indeed claim that we don't care.
