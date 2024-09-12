From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Thu, 12 Sep 2024 06:14:17 +0000
Message-ID: <341087.c2345357736@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2345357736
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> E.g. one could want to boot a homebrew kernel booted by x86_32 BIOS limine but switches to long mode itself, so one would want to target x86_64 for most packages but also be able to build x86_32 limine, and it would be much easier to build all-except-one targets.

Is there enough in the pkgsi686Linux cache for it to be reasonable to get limine from there?

Having a list of targets to build (which could currently exclude RISC-V) sounds reasonable though.  It might be worth looking at the QEMU expression here for inspiration on how to handle target lists.
