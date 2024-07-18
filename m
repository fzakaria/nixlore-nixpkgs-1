From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs cross compiling for raspberry pi armv6l
Date: Thu, 18 Jul 2024 16:06:01 +0000
Message-ID: <319036.c2236949564@nixpkgs.nixlore.dev>
In-Reply-To: <319036@nixpkgs.nixlore.dev>
References: <319036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319036#issuecomment-2236949564
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Ah and it'll use qemu for compiling nodejs?

Yes, `stdenv.hostPlatform.emulator buildPackages` to be exact (that happens to be user mode QEMU when building Linux → Linux).
