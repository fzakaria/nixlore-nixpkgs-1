From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OVMF: add `passthru.mergedFirmware` parameter; xen: use the merged OVMF blob
Date: Mon, 13 Jan 2025 21:36:13 +0000
Message-ID: <373560.c2588269558@nixpkgs.nixlore.dev>
In-Reply-To: <373560@nixpkgs.nixlore.dev>
References: <373560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373560#issuecomment-2588269558
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A question: since `OVMF_CODE.fd` is indeed the wrong blob to use, why does everything in Nixpkgs use it as the de-facto UEFI firmware blob? Why aren't we using the merged version in things like `nixos/qemu-vm`?
