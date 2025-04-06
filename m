From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: XR Linux Driver
Date: Sun, 06 Apr 2025 19:29:49 +0000
Message-ID: <281362.c2781595809@nixpkgs.nixlore.dev>
In-Reply-To: <281362@nixpkgs.nixlore.dev>
References: <281362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281362#issuecomment-2781595809
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have started work on this. I have a build.
```
nix build "github:seanybaggins/nix-home#pkgs.xr-linux-driver"
```

```
./result/bin/xrDriver
zsh: segmentation fault (core dumped)  ./result/bin/xrDriver
```

Message the developer here.
https://discord.com/channels/1156440932846141493/1168293730801942548/1358217498977108078

Currently not sure if the driver segfaulting by passing no arguments is normal behavior.

Does anyone have a system that is not nixos that is able to use the installers from the original repo? What behavior are you able to see?
