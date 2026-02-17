From: "garid3000" <garid3000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pyside6: Include missing wheels and scripts
Date: Tue, 17 Feb 2026 06:47:06 +0000
Message-ID: <277849.c3912629306@nixpkgs.nixlore.dev>
In-Reply-To: <277849@nixpkgs.nixlore.dev>
References: <277849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277849#issuecomment-3912629306
X-GitHub-Login: garid3000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be related to executable `uic` is

- not present in the [nixpkgs/package/kdePackages.qttools](https://mynixos.com/nixpkgs/package/kdePackages.qttools). for Qt6
- present in the [nixpkgs/package/libsForQt5.qt5.qttools](https://mynixos.com/nixpkgs/package/libsForQt5.qt5.qttools) for Qt5 

Why `uic` is not present in the `kdePackages.qttools` in the first places?
