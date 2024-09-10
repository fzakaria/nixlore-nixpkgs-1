From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: add qtwayland to ensure wayland platform support
Date: Tue, 10 Sep 2024 15:32:58 +0000
Message-ID: <341028.c2341272889@nixpkgs.nixlore.dev>
In-Reply-To: <341028@nixpkgs.nixlore.dev>
References: <341028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341028#issuecomment-2341272889
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well according to https://doc.qt.io/qt-6/qmake-environment-reference.html hardcoding QMAKE_XSPEC is still a thing, it looks pretty identical to the [qt5 page](https://doc.qt.io/qt-6/qmake-environment-reference.html) so I'm not sure why you say it's an entirely different system
