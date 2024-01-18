From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python311Packages.nomadnet: 0.4.4 -> 0.4.5, python312Packages.urwid: 2.2.3 -> 2.4.3, python311Packages.lxmf: 0.3.8 -> 0.3.9, python311Packages.rns: 0.6.9 -> 0.7.0
Date: Thu, 18 Jan 2024 08:43:43 +0000
Message-ID: <281721.c1898034860@nixpkgs.nixlore.dev>
In-Reply-To: <281721@nixpkgs.nixlore.dev>
References: <281721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281721#issuecomment-1898034860
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 281721` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  38 packages marked as broken and skipped:

- python312Packages.blocksat-cli
- python312Packages.blocksat-cli.dist
- python312Packages.bpython
- python312Packages.bpython.dist
- python312Packages.configshell
- python312Packages.configshell.dist
- python312Packages.fpdf2
- python312Packages.fpdf2.dist
- python312Packages.hachoir
- python312Packages.hachoir.dist
- python312Packages.netapp-ontap
- python312Packages.netapp-ontap.dist
- python312Packages.nomadnet
- python312Packages.nomadnet.dist
- python312Packages.pijuice
- python312Packages.pijuice.dist
- python312Packages.pudb
- python312Packages.pudb.dist
- python312Packages.pytest-pudb
- python312Packages.pytest-pudb.dist
- python312Packages.python-fx
- python312Packages.python-fx.dist
- python312Packages.python_openzwave
- python312Packages.python_openzwave.dist
- python312Packages.qiling
- python312Packages.qiling.dist
- python312Packages.recline
- python312Packages.recline.dist
- python312Packages.upass
- python312Packages.upass.dist
- python312Packages.urwid
- python312Packages.urwid-readline
- python312Packages.urwid-readline.dist
- python312Packages.urwid.dist
- python312Packages.urwidgets
- python312Packages.urwidgets.dist
- python312Packages.urwidtrees
- python312Packages.urwidtrees.dist

  25 packages failed to build:

- blocksat-cli (python311Packages.blocksat-cli)
- blocksat-cli.dist (python311Packages.blocksat-cli.dist)
- khal
- khal.dist
- maigret
- maigret.dist
- mailman-web
- mailman-web.dist
- python311Packages.django-mailman3
- python311Packages.django-mailman3.dist
- python311Packages.flet
- python311Packages.flet.dist
- python311Packages.fpdf2
- python311Packages.fpdf2.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- sasview
- sasview.dist
- stig
- stig.dist
- tandoor-recipes
- zulip-term
- zulip-term.dist

  133 packages built:

- alot
- alot.dist
- arubaotp-seed-extractor
- baserow
- baserow.dist
- cinnamon.warpinator
- deltachat-cursed
- deltachat-cursed.dist
- electron-cash
- electron-cash.dist
- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist
- fdroidserver
- fdroidserver.dist
- freeipa
- gajim
- gajim.dist
- gigalixir
- gigalixir.dist
- gnome-keysign
- gnome-keysign.dist
- hachoir (python311Packages.hachoir)
- hachoir.dist (python311Packages.hachoir.dist)
- mautrix-telegram
- mautrix-telegram.dist
- mongoaudit
- mongoaudit.dist
- netbox (netbox_3_6)
- nvmet-cli
- nvmet-cli.dist
- onionshare-gui
- onionshare-gui.dist
- peering-manager
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pijuice (python311Packages.pijuice)
- pijuice.dist (python311Packages.pijuice.dist)
- posteid-seed-extractor
- powerdns-admin
- python311Packages.borb
- python311Packages.borb.dist
- python311Packages.bpython
- python311Packages.bpython.dist
- python311Packages.configshell
- python311Packages.configshell.dist
- python311Packages.dj-rest-auth
- python311Packages.dj-rest-auth.dist
- python311Packages.django-allauth
- python311Packages.django-allauth-2fa
- python311Packages.django-allauth-2fa.dist
- python311Packages.django-allauth.dist
- python311Packages.django-otp
- python311Packages.django-otp.dist
- python311Packages.django-two-factor-auth
- python311Packages.django-two-factor-auth.dist
- python311Packages.drf-spectacular
- python311Packages.drf-spectacular.dist
- python311Packages.flask-security-too
- python311Packages.flask-security-too.dist
- python311Packages.lxmf
- python311Packages.lxmf.dist
- python311Packages.netapp-ontap
- python311Packages.netapp-ontap.dist
- python311Packages.nomadnet
- python311Packages.nomadnet.dist
- python311Packages.pudb
- python311Packages.pudb.dist
- python311Packages.pytest-pudb
- python311Packages.pytest-pudb.dist
- python311Packages.python-fx
- python311Packages.python-fx.dist
- python311Packages.python_openzwave
- python311Packages.python_openzwave.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.qrcode
- python311Packages.qrcode.dist
- python311Packages.recline
- python311Packages.recline.dist
- python311Packages.rns
- python311Packages.rns.dist
- python311Packages.upass
- python311Packages.upass.dist
- python311Packages.urwid
- python311Packages.urwid-readline
- python311Packages.urwid-readline.dist
- python311Packages.urwid.dist
- python311Packages.urwidgets
- python311Packages.urwidgets.dist
- python311Packages.urwidtrees
- python311Packages.urwidtrees.dist
- python312Packages.borb
- python312Packages.borb.dist
- python312Packages.lxmf
- python312Packages.lxmf.dist
- python312Packages.qrcode
- python312Packages.qrcode.dist
- python312Packages.rns
- python312Packages.rns.dist
- s-tui
- s-tui.dist
- scli
- scriv
- scriv.dist
- seahub
- social-engineer-toolkit
- sourcehut.metasrht
- sourcehut.metasrht.dist
- targetcli
- targetcli.dist
- todoman
- todoman.dist
- toot
- toot.dist
- topydo
- topydo.dist
- trackma-curses
- trackma-curses.dist
- turses
- turses.dist
- urlscan
- urlscan.dist
- vit
- vit.dist
- wikicurses
- wikicurses.dist
- wikicurses.man
