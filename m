From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Sun, 10 Aug 2025 10:35:59 +0000
Message-ID: <413255.c3172534000@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3172534000
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FEX isn't designed to work without a RootFS, so this is expected. Library forwarding only removes the need for having x86 GL/Vulkan drivers (and other forwarded libraries) in the rootfs.

Any prebuilt rootfs for nixos? A Nixos rootfs stores almost  everything in /nix/store, is it suffice to provide a rootfs containing /run/opengl-driver.
