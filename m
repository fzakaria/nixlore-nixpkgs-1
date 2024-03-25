From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polonium: 0.6.0 -> 1.0b1
Date: Mon, 25 Mar 2024 23:41:56 +0000
Message-ID: <293465.c2019111868@nixpkgs.nixlore.dev>
In-Reply-To: <293465@nixpkgs.nixlore.dev>
References: <293465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293465#issuecomment-2019111868
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version of polonium deprecates Plasma 5 support (and does nothing there) - is there a compromise? Could libsForQt5/plasma5Packages be held back on 0.6.0 while kdePackages gets >1.0?

I thought that release notes stated it is the last version to support plasma5

> Update to Plasma 6. Plasma 5 is still available with this release, but the code quality is worse, it may have more (or fewer) bugs, and it is lacking shortcuts.
