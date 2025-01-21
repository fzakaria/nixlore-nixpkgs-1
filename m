From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Tue, 21 Jan 2025 13:30:03 +0000
Message-ID: <359365.rc1923734039@nixpkgs.nixlore.dev>
In-Reply-To: <359365.rc1923653039@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev> <359365.rc1923653039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#discussion_r1923734039
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/waagent.nix b/nixos/modules/virtualisation/waagent.nix
> @@ -192,6 +192,15 @@ let
>              If set to `null`, the system defaults are used.
>            '';
>          };
> +
> +        OpensslPath = lib.mkOption {

@flokli Done as suggested, thank you!
