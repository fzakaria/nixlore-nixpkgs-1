From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: Add darwin support
Date: Tue, 07 May 2024 22:16:15 +0000
Message-ID: <308204.rc1593164004@nixpkgs.nixlore.dev>
In-Reply-To: <308204.patch.cceeee93ff0b@nixpkgs.nixlore.dev>
References: <308204@nixpkgs.nixlore.dev> <308204.patch.cceeee93ff0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308204#discussion_r1593164004
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/generic.nix b/pkgs/applications/misc/parsec/generic.nix
> @@ -23,34 +23,58 @@
>  , vulkan-loader
>  , gnome
>  , zenity ? gnome.zenity
> +, darwin

is `darwin` used here?
