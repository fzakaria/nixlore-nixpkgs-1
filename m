From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent QGIS can only be run as root on non-NixOS
Date: Thu, 28 Nov 2024 12:37:24 +0000
Message-ID: <356000.c2506023531@nixpkgs.nixlore.dev>
In-Reply-To: <356000@nixpkgs.nixlore.dev>
References: <356000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356000#issuecomment-2506023531
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend using nixGL. 

You can get working qgis and nixGL environment using https://geospatial-nix.today/ . Just enable qgis in APPS tab and enable openGL in OTHER tab. Then click on Create and follow instructions. Just successfully tested on my ubuntu machine.
