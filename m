From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.181.23 -> 3.191.4
Date: Tue, 11 Jun 2024 09:09:36 +0000
Message-ID: <296421.c2160195238@nixpkgs.nixlore.dev>
In-Reply-To: <296421@nixpkgs.nixlore.dev>
References: <296421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296421#issuecomment-2160195238
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 296421` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- standardnotes
```
standardnotes> building '/nix/store/939lj1dfss2k4pg91bhwfmzf022hmxsd-standardnotes-3.191.4.drv'
standardnotes> Running phase: unpackPhase
standardnotes> Running phase: patchPhase
standardnotes> Running phase: updateAutotoolsGnuConfigScriptsPhase
standardnotes> Updating Autotools / GNU config script to a newer upstream version: ./opt/Standard
standardnotes> Updating Autotools / GNU config script to a newer upstream version: Notes/resources/app.asar.unpacked/node_modules/sqlite3/build/Release/obj/gen/sqlite-autoconf-3410100/config.sub
standardnotes> cp: cannot create regular file 'Notes/resources/app.asar.unpacked/node_modules/sqlite3/build/Release/obj/gen/sqlite-autoconf-3410100/config.sub': No such file or directory
```
