From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: add qtwayland to ensure wayland platform support
Date: Wed, 11 Sep 2024 11:58:15 +0000
Message-ID: <341028.c2343469149@nixpkgs.nixlore.dev>
In-Reply-To: <341028@nixpkgs.nixlore.dev>
References: <341028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341028#issuecomment-2343469149
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just add it by default here

The point is to prevent reports from people who don't know how Qt works (that they need a package in first place) and using a non-Qt DE/WM. A `qt.wayland` option adding qtwayland to systemPackages and setting `QT_QPA_PLATFORM=wayland;xcb` for Qt 5 would prevent the most annoying issues (people manually setting wrong QT_QPA_PLATFORM and not installing the package).
