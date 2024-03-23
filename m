From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.containers.cdi.dynamic.nvidia: EGL broken
Date: Sat, 23 Mar 2024 12:18:00 +0000
Message-ID: <297537.c2016476145@nixpkgs.nixlore.dev>
In-Reply-To: <297537@nixpkgs.nixlore.dev>
References: <297537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297537#issuecomment-2016476145
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to somehow synchronize at least the following:

- [ ] CDI generators,
- [ ] https://github.com/NixOS/nixpkgs/blob/fc7ec5e349440957a173a4346734dee8baf6a7d1/pkgs/development/libraries/libglvnd/default.nix#L44,
- [ ] https://github.com/NixOS/nixpkgs/blob/fc7ec5e349440957a173a4346734dee8baf6a7d1/pkgs/development/libraries/vulkan-loader/default.nix#L24,
- [ ] https://github.com/NixOS/nixpkgs/blob/fc7ec5e349440957a173a4346734dee8baf6a7d1/pkgs/development/libraries/ocl-icd/default.nix#L31.

In the worst case we track them manually as we clarify and implement https://github.com/NixOS/nixpkgs/issues/141803

EDIT: CC @Atemu
