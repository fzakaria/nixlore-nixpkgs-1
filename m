From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Tue, 23 Apr 2024 08:32:20 +0000
Message-ID: <290979.rc1575864836@nixpkgs.nixlore.dev>
In-Reply-To: <290979.patch.471ff2c33c99@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev> <290979.patch.471ff2c33c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#discussion_r1575864836
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix

My interpretation of https://github.com/NixOS/nixpkgs/blob/3b8a1a7a70b528c6dd31b160fd7ad3b32d983dbf/CONTRIBUTING.md#commit-conventions was more along the lines of "nixos/nvidia-container-toolkit: rename from virtualisation.containers.cdi" and "nixos/nvidia-container-toolkit: add mount-nvidia-binaries and ... options"
