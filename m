From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.emoji: 2.10.1 -> 2.11.1
Date: Sun, 26 May 2024 03:40:04 +0000
Message-ID: <311351.c2132050314@nixpkgs.nixlore.dev>
In-Reply-To: <311351@nixpkgs.nixlore.dev>
References: <311351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311351#issuecomment-2132050314
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311351` at 2c577baa run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- komikku
- libretranslate
- python311Packages.libretranslate
- python312Packages.argos-translate-files
- python312Packages.argostranslate
- python312Packages.translatehtml

  6 packages failed to build:

- python311Packages.gcal-sync
- python311Packages.ical <https://gist.github.com/natsukium/5a9f7f0bf52df6ed74291cef64f45c87>
- python311Packages.pyrainbird
- python312Packages.gcal-sync
- python312Packages.ical <https://gist.github.com/natsukium/ea4d9683831af3e4e0b9ff3d26959b8d>
- python312Packages.pyrainbird

  19 packages built successfully:

- deltachat-cursed
- dinghy (python311Packages.dinghy)
- ioccheck
- matrix-commander
- octoprint
- opsdroid
- python311Packages.argos-translate-files
- python311Packages.argostranslate
- python311Packages.emoji
- python311Packages.locationsharinglib
- python311Packages.mpris-server
- python311Packages.stanza
- python311Packages.translatehtml
- python312Packages.dinghy
- python312Packages.emoji
- python312Packages.mpris-server
- python312Packages.stanza
- signal-export
- terraform-compliance

--------

Result of `nixpkgs-review pr 311351` at 2c577baa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python312Packages.argos-translate-files
- python312Packages.argostranslate
- python312Packages.translatehtml

  10 packages failed to build:

- home-assistant-component-tests.google
- home-assistant-component-tests.local_calendar
- home-assistant-component-tests.local_todo
- home-assistant-component-tests.rainbird
- python311Packages.gcal-sync
- python311Packages.ical <https://gist.github.com/natsukium/98ffd98b74b678f006b733c5250676d6>
- python311Packages.pyrainbird
- python312Packages.gcal-sync
- python312Packages.ical <https://gist.github.com/natsukium/afd6e384291644a8a57ab888ed1911d2>
- python312Packages.pyrainbird

  24 packages built successfully:

- ascii-draw
- deltachat-cursed
- dinghy (python311Packages.dinghy)
- ioccheck
- komikku
- libretranslate (python311Packages.libretranslate)
- matrix-commander
- monophony
- octoprint
- opsdroid
- python311Packages.argos-translate-files
- python311Packages.argostranslate
- python311Packages.dalle-mini
- python311Packages.emoji
- python311Packages.locationsharinglib
- python311Packages.mpris-server
- python311Packages.stanza
- python311Packages.translatehtml
- python312Packages.dinghy
- python312Packages.emoji
- python312Packages.mpris-server
- python312Packages.stanza
- signal-export
- terraform-compliance
