From: "MisguidedEmails" <MisguidedEmails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt KVM guest stopped working after upgrade to `nixos-24.05`
Date: Mon, 15 Jul 2024 21:45:20 +0000
Message-ID: <320215.c2229493077@nixpkgs.nixlore.dev>
In-Reply-To: <320215@nixpkgs.nixlore.dev>
References: <320215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320215#issuecomment-2229493077
X-GitHub-Login: MisguidedEmails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having the same issue and clearing the nvram doesn't seem to change anything

Similar here. It also only seems to occur with `OVMFFull` and not the regular `OVMF` package. If you build the package without SecureBoot support it seems to work fine. I haven't troubleshooted further to see if it's my machine/setup, an upstream problem, or nixpkgs-specific yet
