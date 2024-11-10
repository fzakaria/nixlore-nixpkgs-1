From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/graphics: clarify assertion message for enable32Bit configuration
Date: Sun, 10 Nov 2024 18:22:02 +0000
Message-ID: <355033.rc1835754622@nixpkgs.nixlore.dev>
In-Reply-To: <355033.patch.8b1cd0960b7c@nixpkgs.nixlore.dev>
References: <355033@nixpkgs.nixlore.dev> <355033.patch.8b1cd0960b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355033#discussion_r1835754622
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

"an", since it's "an ex-eighty-six". Also, any ideas on how we could reword this whole thing? "Only makes sense" doesn't make sense when you don't already know why it doesn't make sense.
