From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyqt6: build QtPdf module, remove unused feature flags
Date: Thu, 10 Jul 2025 11:42:14 +0000
Message-ID: <397111.c3057097959@nixpkgs.nixlore.dev>
In-Reply-To: <397111@nixpkgs.nixlore.dev>
References: <397111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397111#issuecomment-3057097959
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be open to dropping all of the conditionals really. And PyQt is kind of not used by much anymore, so I don't know if we need all of those modules.

PyQt is used by super important geospatial software - [QGIS](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/gis/qgis/unwrapped.nix). I am just working on Qt6 packaging.
