From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Wed, 18 Dec 2024 10:41:23 +0000
Message-ID: <359365.c2550977099@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2550977099
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot I wasn't aware this was possible @codgician 

Do you have any recommandation to cross compile the Arm Image I haven't been able to figure it out for now.

Regarding the configuration, if we use a flake without the azure virtualisation modules (that are in the test flake repo) wouldn't this remove a lot of the Azure support ?

I also believe an improvement (could be in a follow up PR) may be to have `nixos-generate-config` script, add them (azure virtualisation module) in the `hardware-configuration.nix` generated file if it's easy to detect that we're running on Azure from the inside of the VM.

Currently it autodetects and adds the guest virtualisation HyperV module by default.
