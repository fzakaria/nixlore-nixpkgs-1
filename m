From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `linuxKernel.packages.linux_6_8.vhba`
Date: Wed, 03 Apr 2024 00:55:22 +0000
Message-ID: <295717.c2033352848@nixpkgs.nixlore.dev>
In-Reply-To: <295717@nixpkgs.nixlore.dev>
References: <295717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295717#issuecomment-2033352848
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having this issue as well. I'm on the latest kernel on `23.11` (6.8.1). The VHBA module fails to build. The module update has landed in unstable but hasn't been backported to `23.11` yet. Since I need CDEmu for now, I'm forced to stick to 6.7 at the moment.

Not the end of the world, but slightly annoying that some kernel modules on stable are broken right now.
