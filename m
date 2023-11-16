From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils: make `aplay` find pipewire's ALSA library
Date: Thu, 16 Nov 2023 14:45:41 +0000
Message-ID: <267069.c1814589655@nixpkgs.nixlore.dev>
In-Reply-To: <267069@nixpkgs.nixlore.dev>
References: <267069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267069#issuecomment-1814589655
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 267069` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mikutter

  29 packages built:

- MMA
- alsa-scarlett-gui
- alsa-utils
- deltachat-cursed
- deltachat-cursed.dist
- dwm-status
- i3blocks-gaps
- mpdevil
- opencpn
- python310Packages.notify-py
- python310Packages.notify-py.dist
- python310Packages.py3status
- python310Packages.py3status.dist
- python310Packages.toggl-cli
- python310Packages.toggl-cli.dist
- python311Packages.notify-py
- python311Packages.notify-py.dist
- python311Packages.py3status
- python311Packages.py3status.dist
- python311Packages.toggl-cli
- python311Packages.toggl-cli.dist
- rakarrack
- roon-bridge
- roon-server
- safeeyes
- safeeyes.dist
- snis
- solfege
- teams-for-linux

mikutter fails on `master` branch as well.
