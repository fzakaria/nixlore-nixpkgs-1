From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.38.0 -> 0.39.0
Date: Thu, 26 Sep 2024 06:09:16 +0000
Message-ID: <344452.c2376018449@nixpkgs.nixlore.dev>
In-Reply-To: <344452@nixpkgs.nixlore.dev>
References: <344452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344452#issuecomment-2376018449
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/b9642914660a362ed38db90349c9731b9225d6da/pkgs#reviewing-contributions

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on **x86-64**
- [x] executables tested on **x86-64**: *only mpv*

Not tested:

- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

Also tested:

- [x] playing some media files (mp3, oga, webm, ts)
- [x] playing dvb-s media (`dvb://$CHANNEL`)
- [x] JavaScript file in `~/.config/mpv/scripts` that adds some `user-data` properties
- [x] video screenshot

##### Comments

No objections, I approve!
