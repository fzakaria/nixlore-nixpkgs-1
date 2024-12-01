From: "ubruhin" <ubruhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepcb: 1.1.0 -> 1.2.0
Date: Sun, 01 Dec 2024 23:54:17 +0000
Message-ID: <360793.c2510312897@nixpkgs.nixlore.dev>
In-Reply-To: <360793@nixpkgs.nixlore.dev>
References: <360793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360793#issuecomment-2510312897
X-GitHub-Login: ubruhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibrePCB author here. 
Unfortunately we figured out there's a critical runtime bug when building LibrePCB 1.2.0 with Qt5 :sob: We'll completely drop support for Qt5 soon anyway, so the only reasonable fix is to migrate this package to Qt6 now, i.e. before merging this PR.
