From: "fpf3" <fpf3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: efivar
Date: Fri, 16 Jan 2026 16:50:54 +0000
Message-ID: <388309.c3760927105@nixpkgs.nixlore.dev>
In-Reply-To: <388309@nixpkgs.nixlore.dev>
References: <388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388309#issuecomment-3760927105
X-GitHub-Login: fpf3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why we even need EFI by default (for the sd card installer). Or most of these filesystems, for that matter (of which, ZFS is also broken and has been for years). If I'm building an SD card image, it's pretty safe to assume that I'm doing it for an SBC that runs U-Boot or similar, and I'm going to be using ext4 and maybe vfat.
