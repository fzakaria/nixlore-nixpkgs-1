From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libftdi: Rework udev rules and init module
Date: Thu, 20 Feb 2025 06:46:53 +0000
Message-ID: <383534.rc1962947342@nixpkgs.nixlore.dev>
In-Reply-To: <383534.patch.77a9e5d15549@nixpkgs.nixlore.dev>
References: <383534@nixpkgs.nixlore.dev> <383534.patch.77a9e5d15549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383534#discussion_r1962947342
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/libftdi.nix b/nixos/modules/hardware/libftdi.nix
> @@ -0,0 +1,23 @@
> [...]
> +}:
> +
> +let
> +  cfg = config.hardware.libftdi;
> +in
> +{
> +  options.hardware.libftdi = {
> +    enable = lib.mkEnableOption "Enable udev rules for devices supported by libftdi.";

This renders "Whether to enable Enable udev [...]".
