From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS installer cannot detect connection to internet
Date: Sun, 01 Dec 2024 16:30:35 +0000
Message-ID: <360653.c2509953185@nixpkgs.nixlore.dev>
In-Reply-To: <360653@nixpkgs.nixlore.dev>
References: <360653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360653#issuecomment-2509953185
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have manually tested it successfully, and I also just tested the lastest 24.11 ISO and it also worked fine. For detecting internet connectivity calamares quieries a set of urls, and if any of them succeed you're considered connected. Right now this is set to
```
    internetCheckUrl: [ https://geoip.kde.org/v1/calamares, https://cache.nixos.org/ ]
```
Are either of these available on your network inside the VM?
