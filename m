From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deviceTree.applyOverlays: rewrite in Python/libfdt
Date: Tue, 24 Sep 2024 10:34:40 +0000
Message-ID: <341883.c2370893737@nixpkgs.nixlore.dev>
In-Reply-To: <341883@nixpkgs.nixlore.dev>
References: <341883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341883#issuecomment-2370893737
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly filtering on my side did workaround, so indeed filtering seems to be the problem:

```
hardware.deviceTree.filter = "rk3588-orangepi-5-plus.dtb";
```

```
Processing source device tree rockchip/rk3588-orangepi-5-plus.dtb...
  Applying overlay fan-cooling-levels
Saving final device tree rockchip/rk3588-orangepi-5-plus.dtb...
```
