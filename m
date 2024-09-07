From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Sat, 07 Sep 2024 11:47:10 +0000
Message-ID: <339787.rc1748060153@nixpkgs.nixlore.dev>
In-Reply-To: <339787.rc1747757755@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev> <339787.rc1747757755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#discussion_r1748060153
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -10,18 +16,58 @@ in
> [...]
> +      "hid-generic"
> +      "usbhid"
> +
> +      "i2c-designware-core"
> +      "i2c-designware-platform"
> +      "i2c-hid-acpi"
> +
> +      "usbtouchscreen"

My intent is to support as much hardware as possible so this module is as painless as possible
