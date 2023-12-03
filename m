From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Outdated `gnomeExtensions` README.md
Date: Sun, 03 Dec 2023 20:12:15 +0000
Message-ID: <271800.c1837587056@nixpkgs.nixlore.dev>
In-Reply-To: <271800@nixpkgs.nixlore.dev>
References: <271800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271800#issuecomment-1837587056
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They can be found in the `pkgs.gnomeXYExtensions` for XY being a GNOME version. The package names are the extension’s UUID, which can be a bit unwieldy to use. 

As far as I know the full UUID is not required, only `gnomeExtensions.extname` (not `gnomeExtensions.extname@fqdn.example.com`). `gnome45Extensions` also seems to be non-functional: [https://search.nixos.org](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=gnome45)

> `pkgs.gnomeExtensions` is a set of manually curated extensions that match the current `gnome.gnome-shell` versions. Their name is human-friendly, compared to the other extensions sets. Some of its extensions are manually packaged.

Either this is incorrect or I'm interpreting it incorrectly - it seems that some of the extensions here are out of date (e.x: https://github.com/NixOS/nixpkgs/tree/master/pkgs/desktops/gnome/extensions/drop-down-terminal); the last version was for gnome 3.x

Those seem to be the main things. Again, I could be wrong - I'm not super familiar with `nixpkgs` as a whole.
If I'm incorrect please just close the issue. Apologies for any confusion, I was quite busy the other day.
