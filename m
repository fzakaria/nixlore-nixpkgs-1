From: "bububirb" <bububirb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Tue, 22 Jul 2025 05:42:41 +0000
Message-ID: <415996.c3101145708@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#issuecomment-3101145708
X-GitHub-Login: bububirb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. I've noticed that the Vulkan backend introduced in 4.5 is not working in Blender's binaries (both through nix-ld and the blender-bin flake.) ~~Can someone confirm this is the case?~~ Confirmed this PR fixes it.

Steps to reproduce:
- Launch Blender
- Go to Edit > Preferences
- In the System tab, change the backend from OpenGL to Vulkan
- Restart Blender
