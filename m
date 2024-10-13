From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amazon-image: Support UEFI boot on x86
Date: Sun, 13 Oct 2024 19:36:34 +0000
Message-ID: <343939.rc1798522763@nixpkgs.nixlore.dev>
In-Reply-To: <343939.rc1798519114@nixpkgs.nixlore.dev>
References: <343939@nixpkgs.nixlore.dev> <343939.rc1798519114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343939#discussion_r1798522763
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
> @@ -46,7 +46,7 @@ in {
>          defaultText = literalExpression "pkgs.stdenv.hostPlatform.isAarch64";
>          internal = true;
>          description = ''
> -          Whether the EC2 instance is using EFI.
> +          Whether the EC2 instance **only** supports EFI.

But maybe with a deprecation warning instead that it's ignored?
