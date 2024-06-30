From: "if-loop69420" <if-loop69420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: init at 0.4
Date: Sun, 30 Jun 2024 15:41:32 +0000
Message-ID: <322396.c2198601897@nixpkgs.nixlore.dev>
In-Reply-To: <322396@nixpkgs.nixlore.dev>
References: <322396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322396#issuecomment-2198601897
X-GitHub-Login: if-loop69420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need a concrete example install GeoGebra through flatpak (```flatpak install org.geogebra.GeoGebra```) and then run it using ```env DISPLAY=:0 flatpak run org.geogebra.GeoGebra```. It should then run in an xwayland window through xwayland-satellite. I've tested this on niri, which doesn't have a built in mechanism for running things in xwayland. I have tested it with steam and geogebra and it works
