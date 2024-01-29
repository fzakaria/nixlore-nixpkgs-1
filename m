From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 29 Jan 2024 16:37:27 +0000
Message-ID: <284507.rc1469871983@nixpkgs.nixlore.dev>
In-Reply-To: <284507.r1849115728@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.r1849115728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1469871983
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit.nix b/nixos/modules/services/hardware/nvidia-container-toolkit.nix

I wonder whether nvidia would be open to accept something like this upstream. They already have custom setups for debian and RHEL. Maybe they'd accept it in https://github.com/NVIDIA/nvidia-container-toolkit/tree/main/packaging? Or would that be counterproductive?
