From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sparrow aarch64
Date: Fri, 06 Dec 2024 20:47:01 +0000
Message-ID: <362516.c2524147998@nixpkgs.nixlore.dev>
In-Reply-To: <362516@nixpkgs.nixlore.dev>
References: <362516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362516#issuecomment-2524147998
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding aarch64-linux support is doable, but:

- I don't have a good way to test the build other than by using QEMU.
- The required cross-compiling is a load that I don't want to put my laptop through, on an on-going basis.

I'll consider taking on the effort, but only if I get a committed co-maintainer to maintain and test the aarch64-linux build.
