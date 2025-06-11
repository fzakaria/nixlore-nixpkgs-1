From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: Blank plater view with OpenGL error 1286
Date: Wed, 11 Jun 2025 07:21:50 +0000
Message-ID: <415703.c2961531060@nixpkgs.nixlore.dev>
In-Reply-To: <415703@nixpkgs.nixlore.dev>
References: <415703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415703#issuecomment-2961531060
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly.
What has me surprised:

![Image](https://github.com/user-attachments/assets/24f59276-1fa9-4f2f-9df4-bb0fdb1998e3)

This just works here. I run Sway (obviously wayland), though prusa slicer runs through xwayland because it is forced internally. Could you try pulling https://gitlab.archlinux.org/schiele/prusa-slicer/-/blob/8acd24c8e0c21b0753f33416e63f8b54b82609ff/allow_wayland.patch maybe, see if that helps?

I run:
- wayland
- nvidia gpu (but mesa/nouveau drivers!!)
- a version of nixpkgs that contains my wxGTK changes
