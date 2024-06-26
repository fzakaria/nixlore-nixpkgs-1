From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent-nox: missing meta.mainProgram
Date: Wed, 26 Jun 2024 02:17:02 +0000
Message-ID: <322456.c2190404358@nixpkgs.nixlore.dev>
In-Reply-To: <322456@nixpkgs.nixlore.dev>
References: <322456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322456#issuecomment-2190404358
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As qbittorrent has three varients in nixpkgs (`qbittorrent-nox`, `qbittorrent-qt` and `qbittorrent`). I'm not sure what one we want to specify as the actual main program. We could use the same logic we use to separate the pnames.
