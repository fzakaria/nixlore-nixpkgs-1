From: "fpf3" <fpf3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: efivar
Date: Fri, 16 Jan 2026 19:25:06 +0000
Message-ID: <388309.c3761472659@nixpkgs.nixlore.dev>
In-Reply-To: <388309@nixpkgs.nixlore.dev>
References: <388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388309#issuecomment-3761472659
X-GitHub-Login: fpf3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idk if that's exactly what I'm getting at. Like, why would we even default to having efivar with aarch64? How many aarch64 systems use UEFI in practice? How many systems that boot from an SD card are going to need ZFS support? Practically none, right?
