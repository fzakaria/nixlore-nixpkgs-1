From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Wed, 03 Apr 2024 15:56:15 +0000
Message-ID: <301260.c2034995214@nixpkgs.nixlore.dev>
In-Reply-To: <301260@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#issuecomment-2034995214
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Another standalone script I use a lot is extract-ikconfig

And how about if we expose either `pkgs.linux-kernel-scripts.<extract-ikconfig|extract-vmlinux>` or `pkgs.linux_$VERSION.scripts.<extract...>`?

I'd love to see `extract-ikconfig` as well in nixpkgs!

> I have a kernel checkout

Sure, but I prefer (or actually need) certain things to be reproducible across machines as part of a Nix project.

Currently I have packaged the script in my personal NixOS config but I hoped to upstream it.
