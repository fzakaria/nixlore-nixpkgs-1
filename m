From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Mon, 03 Feb 2025 20:42:40 +0000
Message-ID: <379118.rc1939997769@nixpkgs.nixlore.dev>
In-Reply-To: <379118.patch.a05198804cdf@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev> <379118.patch.a05198804cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#discussion_r1939997769
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -85,6 +85,7 @@
>    ./hardware/network/eg25-manager.nix
>    ./hardware/network/intel-2200bg.nix
>    ./hardware/new-lg4ff.nix
> +  ./hardware/nfc-nci.nix

Needs a release notes entry
