From: "Nick1296" <Nick1296@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Wed, 20 Aug 2025 08:59:01 +0000
Message-ID: <344025.c3204938252@nixpkgs.nixlore.dev>
In-Reply-To: <344025@nixpkgs.nixlore.dev>
References: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025#issuecomment-3204938252
X-GitHub-Login: Nick1296
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system, running 25.11 I have akonadictl 6.4.3 (25.04.3)
These are the relevant logs will flood the journal whenever I select the holiday, astronomical and pim events

```
Aug 20 10:51:46 Talos plasmashell[4380]: org.kde.pim.akonadicore:  payload data was:  "\x00\x00\x00\x00\x00%\x8C\xEA\x04\xD4HH\x01\x00\x00\x00\xC4\x00G\x00""a\x00m\x00""e\x00s\x00""c\x00o\x00m\x00 \x00S\x00""c\x00r\x00""a\x00t>
Aug 20 10:51:46 Talos plasmashell[4380]: org.kde.pim.akonadicore: Unable to deserialize payload part: "ENVELOPE" in item 32589 collection 44
Aug 20 10:51:46 Talos plasmashell[4380]: org.kde.pim.akonadicore:  payload data was:  "Delivered-To: [my-email-addres]\nReceived: by 2002:a05:6f02:626:b0:8b:3a85:b7f with SMTP id 38csp1715034rce;\n        Mon, 18 Aug 2025>
Aug 20 10:51:46 Talos plasmashell[4380]: org.kde.pim.akonadicore: Unable to deserialize payload part: "HEAD" in item 32589 collection 44

Aug 20 10:51:46 Talos akonadiserver[5261]: org.kde.pim.akonadiserver: Error while handling command FetchCollections on connection plasmashell-2818422154 (0x194c3d90)
Aug 20 10:51:46 Talos plasmashell[4380]: org.kde.plasma.workspace.calendar: "The shared library was not found."
Aug 20 10:51:46 Talos plasmashell[4380]: org.kde.plasma.workspace.calendar: Could not create Plasma Calendar Plugin:  "/usr/lib/qt/plugins/plasmacalendarplugins/holidaysevents.so"
Aug 20 10:51:46 Talos plasmashell[4380]: org.kde.plasma.workspace.calendar: "The shared library was not found."
Aug 20 10:51:46 Talos plasmashell[4380]: org.kde.plasma.workspace.calendar: Could not create Plasma Calendar Plugin:  "/usr/lib/qt/plugins/plasmacalendarplugins/astronomicalevents.so"

```
Thanks for looking into this!
