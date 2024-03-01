From: "rafameou" <rafameou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.oxygen: fix build
Date: Fri, 01 Mar 2024 12:37:17 +0000
Message-ID: <292377.c1973116384@nixpkgs.nixlore.dev>
In-Reply-To: <292377@nixpkgs.nixlore.dev>
References: <292377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292377#issuecomment-1973116384
X-GitHub-Login: rafameou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, but we should move all the stuff that depends on Qt5 to the qt5 output.

Sorry I misunderstood your other comment, basically we should move `liboxygenstyle5` (and config) into `${libsForQt5.qtbase.bin}/lib/` (I think that's the correct path) as well?
