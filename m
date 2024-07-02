From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers: remove myself
Date: Tue, 02 Jul 2024 18:44:38 +0000
Message-ID: <324101.rc1663007592@nixpkgs.nixlore.dev>
In-Reply-To: <324101.patch.2104f810b06e@nixpkgs.nixlore.dev>
References: <324101@nixpkgs.nixlore.dev> <324101.patch.2104f810b06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324101#discussion_r1663007592
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -343,7 +343,7 @@ in {
>  
>      dddvb = callPackage ../os-specific/linux/dddvb { };
>  
> -    decklink = callPackage ../os-specific/linux/decklink { };
> +    decklink = throw "The decklink kernel module has been removed due to being unmaintained"; # Module removed on 2024-07-02

Why do you remove the `blackmagic-desktop-video` completely. Maybe just remove yourself from the maintainers list there.
Did you ask other people to step in; in case anything breaks in the future or if they want? (i.e. on nixos discourse)
