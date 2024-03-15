From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to successfully run `nixos-install` with `xbootldrMountPoint` option
Date: Fri, 15 Mar 2024 08:54:28 +0000
Message-ID: <296059.c1999199145@nixpkgs.nixlore.dev>
In-Reply-To: <296059@nixpkgs.nixlore.dev>
References: <296059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296059#issuecomment-1999199145
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`'--esp-path=/boot', '--boot-path=/boot/efi'`: looks like your definitions got switched somehow.

Btw it is [recommended](https://uapi-group.org/specifications/specs/boot_loader_specification/#mount-points) to mount the EFI partition at `/efi` instead of `/boot/efi`.
