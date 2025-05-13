From: "Reboot-Codes" <Reboot-Codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Tue, 13 May 2025 20:40:14 +0000
Message-ID: <406800.c2877888712@nixpkgs.nixlore.dev>
In-Reply-To: <406800@nixpkgs.nixlore.dev>
References: <406800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406800#issuecomment-2877888712
X-GitHub-Login: Reboot-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Image](https://github.com/user-attachments/assets/3df0d914-615f-4d93-85b1-b9c2c7bc5bdc)

![Image](https://github.com/user-attachments/assets/7e494fcc-f78a-4f86-8aec-36e5f1bf6537)

Er... are. are you sure about that being an ancestor? Checking out the commands you gave (modified the first to make it work properly, and the 2nd to ensure that I'm not going insane); d89fc19 is *not* an ancestor of 6240366634353a3c11b81bc05163b7c79f073ab0. In fact... I can't get either one to display ancestry using git log and grep (with or without `-q`, using d89fc19 instead of 6240366634353a3c11b81bc05163b7c79f073ab0 in the `git log` itself). Plus... nix-diff shows that d89fc19 *is* using arrow v20, like #406306 mentions.

Does nix only accept the last nixpkgs commit that was covered by hydra for specific packages instead of pulling directly from master? If so, I apologize for wasting your time.
