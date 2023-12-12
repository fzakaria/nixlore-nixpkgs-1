From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Tue, 12 Dec 2023 19:15:02 +0000
Message-ID: <273561.c1852655580@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1852655580
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is installing [python3-sip](https://github.com/qgis/QGIS/blob/545a87b633840b7d203d5dbb69c554d287df0b8e/.docker/qgis3-qt5-build-deps.dockerfile#L76) in their testing container. [python3-sip](https://packages.ubuntu.com/jammy/python3-sip) in Ubuntu 22.04 or even in Debian Sid is SIP version 4 . Maybe we should try to build with `sip_4` package. I'll try that now.
