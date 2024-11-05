From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 20:32:26 +0000
Message-ID: <353880.c2458100237@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#issuecomment-2458100237
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm happy to make the warnings even more severe and annoying for both for users and nixpkgs developers. Maybe also make a big capital comment telling people not to go include QT4 packages for any reason, and note why it's a special exception. But I do not think the lessened security risk and maintenance cost that comes with the removal outweighs the amount of people who use this package on a daily basis.

The ideal solution is to do the exact opposite: users should have as little trouble as possible installing the packages they need, but Nixpkgs forces unfree and insecure packages to have gates, thus making a third-party repo with these warnings disabled an appealing option, despite the lower discoverability.

It could also be argued that Nixpkgs' discoverability isn't as good as it's claimed to be, considering this package was left alone for months before someone noticed that it contains Qt 4. There are plenty of packages in the tree that are just forgotten.
