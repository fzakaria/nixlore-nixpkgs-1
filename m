From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipxe: correct licensing information
Date: Tue, 18 Mar 2025 13:10:54 +0000
Message-ID: <390934.r2694467661@nixpkgs.nixlore.dev>
In-Reply-To: <390934@nixpkgs.nixlore.dev>
References: <390934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390934#pullrequestreview-2694467661
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Please note that Nixpkgs does not yet have a way to programatically identify `GPL-2.0-or-later WITH UBDL-exception` or the `AND` and `OR` logical identifiers in SPDX, so the best we can do is express all of the licenses in a list and add a comment for UBDL.

This is what I did for GNU-EFI and Limine (which distributes a non-GPL fork of GNU-EFI called nyu-efi in its tarballs), seems to be the best option. No worries.

Reviewed-by: lzcunt <lzcunt@users.noreply.github.com>
