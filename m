From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.13
Date: Wed, 29 Jan 2025 12:05:32 +0000
Message-ID: <375730.c2621460036@nixpkgs.nixlore.dev>
In-Reply-To: <375730@nixpkgs.nixlore.dev>
References: <375730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2621460036
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> This driver version is not released for consumer cards. Also see https://www.nvidia.com/en-us/drivers/unix/.

The driver package from cuda is just a regular driver package. It works for consumer cards. I've been using it on nixOS with a package override and it's been working fine.

EDIT: https://gitlab.com/fazzi/nixohess/-/blob/main/hosts/modules/gpu/nvidia/default.nix#L33

Literally just do this.
People already checked, the datacenter drivers are the exact same as the consumer ones. No patches needed.

Sources:
https://forums.developer.nvidia.com/t/565-release-feedback-discussion/310777/442
https://forums.developer.nvidia.com/t/565-release-feedback-discussion/310777/441
