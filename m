From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyqt6: build QtPdf module, remove unused feature flags
Date: Thu, 10 Jul 2025 11:44:06 +0000
Message-ID: <397111.c3057102891@nixpkgs.nixlore.dev>
In-Reply-To: <397111@nixpkgs.nixlore.dev>
References: <397111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397111#issuecomment-3057102891
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can tell in nixpkgs, `with{Multimedia,WebSockets,Location,PrintSupport}` aren't overridden anywhere - so perhaps they should just all go?

In [QGIS](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/gis/qgis) we use Location, Serial and I think we would use QtPdf as well.
