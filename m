From: "rafameou" <rafameou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.oxygen: fix build
Date: Thu, 29 Feb 2024 18:53:12 +0000
Message-ID: <292377.c1971762995@nixpkgs.nixlore.dev>
In-Reply-To: <292377@nixpkgs.nixlore.dev>
References: <292377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292377#issuecomment-1971762995
X-GitHub-Login: rafameou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no Oxygen theme for Qt6, so building the Qt5 variant from an otherwise Qt6 package set doesn't really make sense. You can keep using the 5.27 version of the Oxygen style if you want it for Qt5 apps.

 I thought it had, because both KDE Neon and Arch Linux ships a package called "Oxygen" with version 6 that works fine on QT6/Plasma 6 and even fixes some weird wayland behaviours on it, I haven't manage to get the current oxygen 5.27 working on plasma 6. Sorry.
