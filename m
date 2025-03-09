From: "MayNoii" <MayNoii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 09 Mar 2025 17:31:21 +0000
Message-ID: <287923.c2708976452@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2708976452
X-GitHub-Login: MayNoii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this config, it's working great! Just a note, though, that VueTorrent has now been added to nixpkgs, so you can just point to it with `${pkgs.vuetorrent}/share/vuetorrent` instead of downloading a release zip.

Also, a question - the default download directory of `/var/lib/qBittorrent/qBittorrent/downloads` has full permissions, how does one access it as a regular user? Are we recommended to add our user to the "qbittorrent" group, similar to how the Transmission module works?
