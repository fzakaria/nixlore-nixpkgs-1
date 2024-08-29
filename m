From: "knoopx" <knoopx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation-de: 2.2.1 -> 3.0.2
Date: Thu, 29 Aug 2024 16:56:46 +0000
Message-ID: <299298.c2318375149@nixpkgs.nixlore.dev>
In-Reply-To: <299298@nixpkgs.nixlore.dev>
References: <299298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299298#issuecomment-2318375149
X-GitHub-Login: knoopx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got the latest version working here: https://github.com/knoopx/nix/blob/master/pkgs/es-de.nix . i dont think there's a need to patch the default `es_find_rules.xml`. i guess people just edit `~/ES-DE/custom_systems/es_find_rules.xml` to fit their needs. **UPDATE**: the scraper segfaults with a stack overflow. using the appimage for now.
