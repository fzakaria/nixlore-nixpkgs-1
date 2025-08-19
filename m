From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Tue, 19 Aug 2025 21:01:52 +0000
Message-ID: <344025.c3202212066@nixpkgs.nixlore.dev>
In-Reply-To: <344025@nixpkgs.nixlore.dev>
References: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025#issuecomment-3202212066
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing holidays and astronomical events but calendar events don't show up even if I enable the plugin and select one or more calendars. Possibly related journal output:
```
akonadiserver[3875]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f44a02b0e40) )
akonadiserver[3875]: org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7f44a02b0e40) identified as "plasmashell-1562817475 - 643336752"
akonadiserver[3875]: org.kde.pim.akonadiserver: Error while handling command FetchCollections on connection plasmashell-1562817475 (0xfd8f400)
```
