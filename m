From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Sun, 30 Aug 2026 02:32:10 +0000
Message-ID: <410814.c5466253977@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-5466253977
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for `open-music-kontrollers.synthpod`, it looks like the various ui toolkit options can be enabled individually, I think. Compilation seems to behave just fine, and the aur package (while outdated) corraborates that gtk/qt are optional deps, so we can choose which toolkit to build with. I'm not familiar enough with this particular kind of plugin to test it myself, but I figured I would leave my findings here, for any other audio-inclined folks to look into
