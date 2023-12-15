From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Fri, 15 Dec 2023 08:07:34 +0000
Message-ID: <273561.c1857450300@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1857450300
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is that the version of PyQt5-sip corresponds to a SIP ABI version. Right now, the latest is v12.14, but we only have PyQt5-sip v12.13.0. The latest compatible pair then seem to be SIP v6.7.12 and PyQt5-sip v12.13.0.

Yes, this makes a sense.
