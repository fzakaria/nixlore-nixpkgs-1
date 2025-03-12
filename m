From: "noah-thor" <noah-thor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Wed, 12 Mar 2025 01:31:03 +0000
Message-ID: <286672.c2716141931@nixpkgs.nixlore.dev>
In-Reply-To: <286672@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#issuecomment-2716141931
X-GitHub-Login: noah-thor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for systemd-boot, not grub. I am not sure how grub handles it.

Making systemd-boot update to the latest generation when `@default saved` is enabled would require modifying EFI vars as part of the NixOS build, which I think will add complexity. As it is now, the option will follow directly the default behavior described in the systemd-boot manual.
