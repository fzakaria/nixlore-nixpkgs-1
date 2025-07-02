From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sparrow aarch64
Date: Wed, 02 Jul 2025 15:42:02 +0000
Message-ID: <362516.c3028348295@nixpkgs.nixlore.dev>
In-Reply-To: <362516@nixpkgs.nixlore.dev>
References: <362516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362516#issuecomment-3028348295
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome 👍 

I added support for aarch64-linux in one of my Nix flakes, which you can test from an aarch64-linux host like this:

`nix run github:emmanuelrosa/btc-clients-nix/sparrow-aarch64#.sparrow`

_sparrow-aarch64_ is the name of the temporary branch in my repo.

But, beware that the NixOS build cache doesn't currently have the JDK build that sparrow needs, so the above command will also build OpenJDK and OpenJFX.

I was able to build and run the aarch64-linux build of sparrow on my x86_64-linux using QEMU. The webcam didn't work (which is what I expected), but otherwise it worked. Slowly.

Let me know how it works out. Also, if you're not already a Nixpkgs maintainer you'll need to add yourself to the list so that I can add you as a maintainer. See https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
