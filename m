From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.libmateweather: build against libsoup_3
Date: Fri, 18 Apr 2025 10:50:55 +0000
Message-ID: <398828.c2815240565@nixpkgs.nixlore.dev>
In-Reply-To: <398828@nixpkgs.nixlore.dev>
References: <398828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398828#issuecomment-2815240565
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Locations files are searched via [`MATEWEATHER_XML_LOCATION_DIR`](https://github.com/search?q=repo%3Amate-desktop%2Flibmateweather+MATEWEATHER_XML_LOCATION_DIR&type=code), which is `pkgdatadir`. I did try patching libmateweather to print its value and I don't expect this incorrect, unfortunately I don't really use this applet and don't know when exactly this starts to break. I can only say [it works in 2023](https://github.com/NixOS/nixpkgs/pull/262496#issuecomment-1773757049) :upside_down_face:
