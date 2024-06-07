From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.137.6 -> 0.141.2
Date: Fri, 07 Jun 2024 09:15:52 +0000
Message-ID: <317564.c2154434621@nixpkgs.nixlore.dev>
In-Reply-To: <317564@nixpkgs.nixlore.dev>
References: <317564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317564#issuecomment-2154434621
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails because they got around to setting up a linux "packaging" workflow for themselves that e.g. generates the desktop file from a template and packages everything up into a "we have AppImage at home" bundle that mimics the macOS app bundle and assumes you are running ubuntu 22.04 or something with hopefully most of the 2nd order dependencies installed. (they copy direct dependency libraries into the bundle)

Thank you for pointing this out.
What does it imply for us then ? We have to change the derivation ?
