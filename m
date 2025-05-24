From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Offer compressed image download
Date: Sat, 24 May 2025 15:32:24 +0000
Message-ID: <278715.c2906893789@nixpkgs.nixlore.dev>
In-Reply-To: <278715@nixpkgs.nixlore.dev>
References: <278715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278715#issuecomment-2906893789
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the point here?  The images have squashfs, so they're pretty compressed inside.

Test case: `nixos-minimal-25.05.802216.55d1f923c480-x86_64-linux.iso` with `gz -9` compresses to `0.994` of its size, which does not feel worth it at all.
