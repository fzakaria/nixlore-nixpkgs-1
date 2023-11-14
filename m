From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] targetcli: 2.1.56 -> 2.1.57
Date: Tue, 14 Nov 2023 11:41:22 +0000
Message-ID: <266308.c1810047294@nixpkgs.nixlore.dev>
In-Reply-To: <266308@nixpkgs.nixlore.dev>
References: <266308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266308#issuecomment-1810047294
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like something is going wrong on aarch64-linux in the test:
```
initiatorRootDisk # [    0.639342] virtio_net virtio0 enp0s1: renamed from eth0
initiatorRootDisk # ipconfig: ens9: SIOCGIFINDEX: No such device
initiatorRootDisk # ipconfig: no devices to configure
```
however, this is already broken on master
