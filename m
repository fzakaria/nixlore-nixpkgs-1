From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Wed, 27 Nov 2024 15:54:59 +0000
Message-ID: <334984.c2504231486@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#issuecomment-2504231486
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still woks fine for me (latest unstable), all libs are detected without putting stuff into `systemPackages`
However, K900 was against merging mainly due to hacks like `"-DQt6_DIR=${qtbase}/lib/cmake/Qt6"`
This is no proper solution, someone should figure out what's wrong with `CMakeLists.txt` and why qt6 is not normally detected. I am not interested anymore.
Btw, running a real [wallpaper engine in wine](https://github.com/m3t4f1v3/wallpaper-engine-using-wine) is also possible.
