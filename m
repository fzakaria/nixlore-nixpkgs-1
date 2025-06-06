From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 06 Jun 2025 06:11:42 +0000
Message-ID: <414394.rc2131571775@nixpkgs.nixlore.dev>
In-Reply-To: <414394.patch.be874803794b@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev> <414394.patch.be874803794b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#discussion_r2131571775
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/refind/refind.nix b/nixos/modules/system/boot/loader/refind/refind.nix

I wonder if we can implement secureboot, but that would require the kernel and initrd to be signed by sbctl in addition to a signed bootloader.

Limine hashes the former and loads only if they match, so we didn't have to sign them, only signing bootloader was enough.
