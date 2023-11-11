From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Sat, 11 Nov 2023 02:38:33 +0000
Message-ID: <262469.c1806640371@nixpkgs.nixlore.dev>
In-Reply-To: <262469@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#issuecomment-1806640371
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @lizelive,

have you though about taking an approach similar to the Blender when it comes to CUDA  support? See this [blender/default.nix#L8](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/misc/blender/default.nix#L8) line.

I think you can similarly add it as a conditional input and then toggle the unit tests based on whether it has been set.
