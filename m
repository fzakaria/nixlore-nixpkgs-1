From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aliza: init at 1.9.7
Date: Mon, 05 Feb 2024 17:34:26 +0000
Message-ID: <285657.c1927545750@nixpkgs.nixlore.dev>
In-Reply-To: <285657@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657#issuecomment-1927545750
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it would make more sense to import `libsForQt5` as an argument in the package, and access the qt packages through `libsForQt5.<name>`?

To be honest, I do not like that extra scoping.
I don't believe QT5/QT6 libraries are so important to the point of deserving an "overlay" like this.
X11 is way more important than this, and no one created a "libsForXorg.callPackage"  (yet).

Also it contaminates some decisions. I remember when cmake was wrapped under libsForQt5.callPackage...
