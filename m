From: "Computerdores" <Computerdores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/boot/luksroot.nix: cryptsetup-askpass never exits
Date: Sun, 22 Feb 2026 23:15:17 +0000
Message-ID: <413165.c3941892870@nixpkgs.nixlore.dev>
In-Reply-To: <413165@nixpkgs.nixlore.dev>
References: <413165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413165#issuecomment-3941892870
X-GitHub-Login: Computerdores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also seeing this issue with the initrd ssh config from the [wiki page](https://wiki.nixos.org/wiki/Remote_disk_unlocking#Setup) on the quickemu nixos minimal unstable VM

Edit for more detail: As OP described the unlock works in the background, but in the ssh session it shows the waiting 10 seconds message until the ssh client realises that the connection has died.
