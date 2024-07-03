From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers: remove myself
Date: Wed, 03 Jul 2024 06:18:12 +0000
Message-ID: <324101.rc1663562900@nixpkgs.nixlore.dev>
In-Reply-To: <324101.patch.2104f810b06e@nixpkgs.nixlore.dev>
References: <324101@nixpkgs.nixlore.dev> <324101.patch.2104f810b06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324101#discussion_r1663562900
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -133,6 +133,7 @@ mapAliases ({
>    bitwarden = bitwarden-desktop; # Added 2024-02-25
>    bitwig-studio1 = throw "bitwig-studio1 has been removed, you can upgrade to 'bitwig-studio'"; # Added 2023-01-03
>    bitwig-studio2 = throw "bitwig-studio2 has been removed, you can upgrade to 'bitwig-studio'"; # Added 2023-01-03
> +  blackmagic-desktop-video = throw "blackmagic-desktop-video has been due to being unmaintained"; # Added 2024-07-02

"has been due to"?
