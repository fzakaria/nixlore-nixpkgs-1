From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Fri, 05 Jan 2024 10:22:11 +0000
Message-ID: <277694.rc1442709547@nixpkgs.nixlore.dev>
In-Reply-To: <277694.rc1442678401@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev> <277694.rc1442678401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#discussion_r1442709547
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -144,6 +146,7 @@ let
>  
>      patches = if libsOnly then null else patches;
>      inherit prePatch postPatch patchFlags;
> +    #inherit preInstall postInstall;

Woops yes, I went too fast ... thanks !
