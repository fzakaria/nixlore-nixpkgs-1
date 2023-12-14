From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Thu, 14 Dec 2023 21:21:32 +0000
Message-ID: <273561.c1856628144@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1856628144
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking [Flatpak com.riverbankcomputing.PyQt.BaseApp](https://github.com/flathub/com.riverbankcomputing.PyQt.BaseApp) which is used to build QGIS Flatpak package:

* in branch 5.15-21.08 (older one) they build sip-6.7.9 with PyQt5_sip-12.12.1
* in branch  5.15-23.08 (latest one) they build sip-6.8.1 with PyQt5_sip-12.13.0

In Nixpkgs we have

* 23.11: sip 6.7.12 + pyqt5_sip 12.11.0
* unstable: sip 6.7.12 + 12.13.0 (after our PR) (EDIT: sip 6.8.0 is now in `python-updates` branch)
