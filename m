From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing gmenu and gtop library gnome extension problem
Date: Thu, 08 Aug 2024 14:29:43 +0000
Message-ID: <325497.c2275976927@nixpkgs.nixlore.dev>
In-Reply-To: <325497@nixpkgs.nixlore.dev>
References: <325497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325497#issuecomment-2275976927
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also needs to put the gtop package in the path. See [`services.xserver.desktopManager.gnome.sessionPath`](https://search.nixos.org/options?channel=unstable&show=services.xserver.desktopManager.gnome.sessionPath)

Alternatively you can get the extension by installing the `gnomeExtensions.tophat` package, which is the preferred way
