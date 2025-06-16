From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.shiboken2: reverse dependencies have to use python312
Date: Mon, 16 Jun 2025 20:50:55 +0000
Message-ID: <417345.c2978093046@nixpkgs.nixlore.dev>
In-Reply-To: <417345@nixpkgs.nixlore.dev>
References: <417345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417345#issuecomment-2978093046
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typstwriter works fine.
Linien-gui is already broken in other ways, so I'm not touching that.

> Other than `magicgui` and `superqt`, i don't see any obvious problematic libraries pulling in shiboken2

Shiboken2 is only an optional dependency of superqt.
Magicgui is only used by napari, which I already fixed.
