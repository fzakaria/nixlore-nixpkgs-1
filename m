From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Tue, 01 Jul 2025 16:41:51 +0000
Message-ID: <421549.c3024776397@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3024776397
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is similar to #387785 from Mar 6, but goes one step forward by removing the `virtualisation.libvirtd.qemu.ovmf` submodule.  Implementation of firmware descriptor JSON differs as the former constructs from scratch, while this one merely patches the image and template paths.
