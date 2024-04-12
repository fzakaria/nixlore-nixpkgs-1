From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6: 6.6.3 -> 6.7.0
Date: Fri, 12 Apr 2024 02:40:32 +0000
Message-ID: <300933.c2050863457@nixpkgs.nixlore.dev>
In-Reply-To: <300933@nixpkgs.nixlore.dev>
References: <300933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300933#issuecomment-2050863457
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. kdePackages(original qt6Packages).`waylib` (should fix in https://github.com/vioken/waylib/pull/303 )，this package does not need to block qt6 update

2. For gammaray, try this patch https://github.com/KDAB/GammaRay/pull/921
3.  PySide6 6.7.0 is now available: https://pypi.org/project/PySide6/
