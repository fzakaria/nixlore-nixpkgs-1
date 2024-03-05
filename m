From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-wayland-unwrapped: 1.7.5+wayland2 -> 1.7.5+wayland3
Date: Tue, 05 Mar 2024 20:35:08 +0000
Message-ID: <293547.c1979592635@nixpkgs.nixlore.dev>
In-Reply-To: <293547@nixpkgs.nixlore.dev>
References: <293547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293547#issuecomment-1979592635
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to have some problems with images: 
```
Helpers.IconFetcher-WARNING **: 21:33:30.502: Failed to load image: |/run/current-system/sw/share/icons/hicolor/scalable/apps/foot.svg|
 40 40 Couldn’t recognize the image file format for file “/run/current-system/sw/share/icons/hicolor/scalable/apps/foot.svg” ((nil))
```
