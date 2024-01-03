From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Wed, 03 Jan 2024 18:46:41 +0000
Message-ID: <277694.rc1440802298@nixpkgs.nixlore.dev>
In-Reply-To: <277694.rc1440427040@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev> <277694.rc1440427040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#discussion_r1440802298
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -19,10 +19,12 @@
> [...]
>  , ibtSupport ? false
>  
> -, prePatch ? ""
> +, prePatch ? null
>  , postPatch ? null
>  , patchFlags ? null
>  , patches ? [ ]
> +, preInstall ? null

I did test the package, but I probably forgot to also remove my temporary patch in my configuration.nix when testing. Will test again, because what you're saying makes sense
