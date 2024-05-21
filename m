From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Tue, 21 May 2024 18:37:28 +0000
Message-ID: <313440.c2123223191@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2123223191
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that "The GSP firmware is now used by default on all GPUs which support it" the nvidia nixos module should always load the firmware (not for the open drivers only) https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/hardware/video/nvidia.nix#L537

Good catch, will make a change to the module.
