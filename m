From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.1.2 -> 9.2.0
Date: Mon, 23 Dec 2024 10:42:50 +0000
Message-ID: <366483.c2559419013@nixpkgs.nixlore.dev>
In-Reply-To: <366483@nixpkgs.nixlore.dev>
References: <366483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366483#issuecomment-2559419013
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This apparently broke the build on *-darwin and consequently is blocking the `nixpkgs-unstable` channel. Example on Hydra: https://hydra.nixos.org/build/282509711

I think that needs apple-sdk_13 https://developer.apple.com/documentation/hypervisor/4061657-hv_vm_config_get_default_ipa_siz?changes=l_6
