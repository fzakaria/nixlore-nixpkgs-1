From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6.wrapQtAppsHook: add qtbase and qtwayland to propagatedBuildInputs
Date: Thu, 21 Mar 2024 03:41:05 +0000
Message-ID: <269674.c2011162944@nixpkgs.nixlore.dev>
In-Reply-To: <269674@nixpkgs.nixlore.dev>
References: <269674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269674#issuecomment-2011162944
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Not tested on darwin (I don't have the device)
2. Should move libs to depsTargetTargetPropagated(but the [qt5 patch](https://github.com/NixOS/nixpkgs/pull/220518) is still marked as draft, @Artturin Are there still obstacles to doing this?) 
3. qt5.wrapQtAppsHook always propagate qtwayland in linux，maybe we should add `qt5.wrapQtClisHook`
