From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing: enable Rust by default if available
Date: Sat, 12 Oct 2024 08:48:41 +0000
Message-ID: <345980.rc1797636359@nixpkgs.nixlore.dev>
In-Reply-To: <345980.rc1794316829@nixpkgs.nixlore.dev>
References: <345980@nixpkgs.nixlore.dev> <345980.rc1794316829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345980#discussion_r1797636359
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -108,6 +108,7 @@ let
>  
>    commonStructuredConfig = import ./common-config.nix {
>      inherit lib stdenv version;
> +    rustAvailable = lib.meta.availableOn stdenv.hostPlatform rustc;

Ehh apologies, you even mentioned gstreamer part before already! How embarrassing :see_no_evil: 
Will take a look.
