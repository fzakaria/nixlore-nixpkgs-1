From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] [24.11] Backport gnome updates/fixes
Date: Sun, 15 Dec 2024 14:37:37 +0000
Message-ID: <365374.c2543898119@nixpkgs.nixlore.dev>
In-Reply-To: <365374@nixpkgs.nixlore.dev>
References: <365374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365374#issuecomment-2543898119
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think any of the GNOME packagers use stable so you are on your own testing the changes :-)

For commits authored or fixed-up by me: Cinnamon `polkit_gnome` removal f1452499890d91110682c2c27f9ca62fa276f0e4 depends on a major [Cinnamon bump](https://github.com/linuxmint/cinnamon/commit/9945a8aca1550a19d377cdcb19f8addab994260e), `gedit` (and `libgedit-*` friends) bump 70e1c8e072101d2884c757d23229260838fc686d 8c2c0a4bd153c2aaafa0668312122e534160c31e 6a62c7431f2212f72049097b2ed79b93d81433bf contains both [API breaks](https://gitlab.gnome.org/World/gedit/libgedit-tepl/-/commit/9849d2dc59863592b7395303262058c75f5e9151) and [feature removals](https://gitlab.gnome.org/World/gedit/gedit/-/blame/9be74ebbc21692a0dc5fd2c0c5a1d15ceeb2e457/NEWS#L7), the `gnome-circle` team commit 6ae9f7472ae8997c642e9ce0b9d87efd551afc80 breaks [ofborg-eval-lib-tests](https://gist.github.com/GrahamcOfBorg/967ae795a807223c675824e895b2d988).
