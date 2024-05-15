From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Gnome Extension - OpenWeather Refined
Date: Wed, 15 May 2024 11:52:55 +0000
Message-ID: <310277.c2112327164@nixpkgs.nixlore.dev>
In-Reply-To: <310277@nixpkgs.nixlore.dev>
References: <310277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310277#issuecomment-2112327164
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this is listed in [`extensions.json`](https://raw.githubusercontent.com/NixOS/nixpkgs/d85ca92dd2ccdd64ea8ad7c1f8fbaf8207f56841/pkgs/desktops/gnome/extensions/extensions.json) but has the same `pname` as the old extension. I guess it needs renaming here: https://github.com/NixOS/nixpkgs/blob/d85ca92dd2ccdd64ea8ad7c1f8fbaf8207f56841/pkgs/desktops/gnome/extensions/extensionRenames.nix

Not sure why it didn't get put in `collisions.json`: https://github.com/NixOS/nixpkgs/blob/d85ca92dd2ccdd64ea8ad7c1f8fbaf8207f56841/pkgs/desktops/gnome/extensions/collisions.json
