From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Sat, 11 Nov 2023 03:15:06 +0000
Message-ID: <262469.c1806652495@nixpkgs.nixlore.dev>
In-Reply-To: <262469@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#issuecomment-1806652495
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have you though about taking an approach similar to the Blender when it comes to CUDA support? See this [blender/default.nix#L8](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/misc/blender/default.nix#L8) line.

The cudaSupport should be done through torch. torch has the attributes of cudaSupport.
https://github.com/NixOS/nixpkgs/blob/85f1ba3e51676fa8cc604a3d863d729026a6b8eb/pkgs/development/python-modules/torch/default.nix#L432-L439
