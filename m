From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Thu, 12 Sep 2024 14:49:34 +0000
Message-ID: <341087.c2346517458@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2346517458
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I have some hopes that we’ll be able to switch new legacy BIOS installations of NixOS to use Limine instead of GRUB at some point, given its much better maintenance state and the problems GRUB has caused us in the past. So I’m definitely in favour of aligning this with other bootloaders in Nixpkgs by default rather than focusing on the OS developer use‐case.

(There are no concrete plans for this and I have not coordinated it with anyone beyond bringing the idea up a couple times, so don’t take this as any official statement. But the problems with GRUB are well‐known and I feel a BIOS bootloader with decent maintenance would be an easier sell than the U‐Boot UEFI shim that has been proposed to solve the GRUB problem in the past.)

I will test the build on Darwin.
