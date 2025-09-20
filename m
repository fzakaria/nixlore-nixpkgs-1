From: "wiessall" <wiessall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Sat, 20 Sep 2025 10:13:03 +0000
Message-ID: <344025.c3314875428@nixpkgs.nixlore.dev>
In-Reply-To: <344025@nixpkgs.nixlore.dev>
References: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025#issuecomment-3314875428
X-GitHub-Login: wiessall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Spatchy I have the same setup, syncing Nextcloud calendar to KOrganizer. I had:
```
kdePackages.akonadi
kdePackages.akonadi-import-wizard
kdePackages.kdepim-addons
kdePackages.kdepim-runtime
kdePackages.libkdepim
```
and enabling Calendar Events in the Digital Clock settings displayed my calendars correctly.
 After some updates this didn't work for me anymore. Now (plasmashell 6.4.4 and akonadictl 6.5.0) I also had to add
```kdePackages.akonadi-calendar``` to my config and my events are displayed again in the widget.
