From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 29 Jan 2024 21:35:20 +0000
Message-ID: <284507.rc1470247452@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1469871983@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1469871983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1470247452
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit.nix b/nixos/modules/services/hardware/nvidia-container-toolkit.nix

Although I like the idea of contributing to the nvidia-container-toolkit, I think in this specific case we cannot do that, because everything under NixOS/nixpkgs has to be resolvable on the tree.

So, we could contribute a flake or a derivation to nvidia-container-toolkit, but for it to be available in NixOS/nixpkgs we would still need to basically provide it here as well.
