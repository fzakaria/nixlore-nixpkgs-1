From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: live555
Date: Fri, 01 Mar 2024 21:42:16 +0000
Message-ID: <280885.c1973963962@nixpkgs.nixlore.dev>
In-Reply-To: <280885@nixpkgs.nixlore.dev>
References: <280885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280885#issuecomment-1973963962
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!
For my configuration (from nixpkgs/master) it still need previous version:
```
error: 1 dependencies of derivation '/nix/store/c2dijmlxkd4bc9f2i8jdi3rsk8sywpyc-live555-2024.02.23.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1r5zj78wirxfycb1916jkrdg2c3br56m-libvlc-3.0.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2y403vqjxs28z77gpph2ciyx812y7r6m-elisa-23.08.5.drv' failed to build

```
Is it because I'm still with plasma 5?
