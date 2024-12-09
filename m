From: "pixL404" <pixL404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update NixOS Module evremap
Date: Mon, 09 Dec 2024 09:25:04 +0000
Message-ID: <362661.rc1875641266@nixpkgs.nixlore.dev>
In-Reply-To: <362661.rc1875492260@nixpkgs.nixlore.dev>
References: <362661@nixpkgs.nixlore.dev> <362661.rc1875492260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362661#discussion_r1875641266
X-GitHub-Login: pixL404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/evremap.nix b/nixos/modules/services/misc/evremap.nix
> @@ -63,6 +63,18 @@ in
> [...]
> +            type = lib.types.nullOr lib.types.str;
> +            default = null;
> +            example = "usb-0000:07:00.3-2.1.1/input0";
> +            description = ''
> +              If you have multiple devices with the same name, you can optionally
> +              specify this attribute.
> +
> +              If available, the value will be printed when running `evremap list-devices` with elevated permissions.

That may be my German trying to creep into English lol

I'll push your proposal in the evening today
