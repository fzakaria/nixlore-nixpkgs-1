From: "knoopx" <knoopx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation-de: 2.2.1 -> 3.0.2
Date: Mon, 02 Sep 2024 08:22:20 +0000
Message-ID: <299298.c2324117064@nixpkgs.nixlore.dev>
In-Reply-To: <299298@nixpkgs.nixlore.dev>
References: <299298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299298#issuecomment-2324117064
X-GitHub-Login: knoopx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @knoopx I have also tried your version, and it works but did not manage to get the libretro cores configured. Scraping from "TheGamesDB" works though.

you need to manually edit `~/ES-DE/custom_systems/es_find_rules.xml` and append libretro cores path or just re-use the nixpkgs patch.
