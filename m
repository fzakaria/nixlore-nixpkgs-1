From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/graphics: clarify assertion message for enable32Bit configuration
Date: Tue, 12 Nov 2024 08:24:42 +0000
Message-ID: <355033.rc1837665087@nixpkgs.nixlore.dev>
In-Reply-To: <355033.rc1835754622@nixpkgs.nixlore.dev>
References: <355033@nixpkgs.nixlore.dev> <355033.rc1835754622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355033#discussion_r1837665087
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/graphics.nix b/nixos/modules/hardware/graphics.nix
> @@ -101,7 +101,7 @@ in
>      assertions = [
>        {
>          assertion = cfg.enable32Bit -> pkgs.stdenv.hostPlatform.isx86_64;
> -        message = "`hardware.graphics.enable32Bit` only makes sense on a 64-bit system.";
> +        message = "`hardware.graphics.enable32Bit` only makes sense on a x86_64 system.";

Most hardware out there doesn't really support that, we can revisit if there's ever an actual need.
