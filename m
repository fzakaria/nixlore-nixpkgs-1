From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffutils-3.10 armv6l-linux linux on qemu
Date: Mon, 22 Apr 2024 10:04:06 +0000
Message-ID: <302050.c2068993451@nixpkgs.nixlore.dev>
In-Reply-To: <302050@nixpkgs.nixlore.dev>
References: <302050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302050#issuecomment-2068993451
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the opposite is the case, no? armv6l is getting more and more rare, it's very slow, so compiling a whole distro is a big ask. I expect most building for armv6l to be compiled with qemu.

That's exactly my point.  With RISC-V, there will be a point in the future where we can remove the hack, because people won't be using qemu for builds much.  For armv6l, people will probably be using QEMU forever, so the argument that it's a time-limited hack doesn't apply, unless we want to stop supporting armv6l entirely (which I don't think would be desirable).
