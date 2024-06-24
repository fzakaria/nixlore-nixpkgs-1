From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME cartridges: games not appearing in search
Date: Mon, 24 Jun 2024 02:24:47 +0000
Message-ID: <322013.c2185469246@nixpkgs.nixlore.dev>
In-Reply-To: <322013@nixpkgs.nixlore.dev>
References: <322013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322013#issuecomment-2185469246
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not very familiar with gnome search providers, but after taking a quick look at the package's output path it seems it is installed  correctly to `$out/share/gnome-shell/search-providers/page.kramo.Cartridges.SearchProvider.ini`; fields like the DesktopId and ObjectPath seem to be correct as well. given that it also shows up in gnome's settings, i lean towards this possibly being an upstream bug?

i'm going to be switching back to gnome after trying out plasma 6 for the last few months, so i'll be able to do some better testing then. thanks for letting me know about this!
