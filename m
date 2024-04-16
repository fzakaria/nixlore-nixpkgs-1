From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dbus-python: 1.2.18 -> 1.3.2
Date: Tue, 16 Apr 2024 22:35:04 +0000
Message-ID: <272150.c2060021866@nixpkgs.nixlore.dev>
In-Reply-To: <272150@nixpkgs.nixlore.dev>
References: <272150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272150#issuecomment-2060021866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> test `ffado`, it should be able to import `dbus.mainloop.pyqt5`

I think the new pc file contains a wrong prefix, hence pyqt5 can't find the dependency via our patch.
