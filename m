From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/installer/cd-dvd: UEFI boot doesn't work
Date: Thu, 27 Mar 2025 20:07:24 +0000
Message-ID: <393759.c2759359135@nixpkgs.nixlore.dev>
In-Reply-To: <393759@nixpkgs.nixlore.dev>
References: <393759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393759#issuecomment-2759359135
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to reproduce the issue. I've tested the ISO on:

- Multiple physical machines
- GNOME Boxes
- virt-manager

And it's booted in UEFI on every single one of them. Both the builds from unstable and the build downloadable from the nixos.org homepage.
