From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: remove
Date: Mon, 05 May 2025 13:51:03 +0000
Message-ID: <404374.rc2073491109@nixpkgs.nixlore.dev>
In-Reply-To: <404374.patch.c96ec3711e6f@nixpkgs.nixlore.dev>
References: <404374@nixpkgs.nixlore.dev> <404374.patch.c96ec3711e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404374#discussion_r2073491109
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1653,6 +1653,7 @@ mapAliases {
>    shout = nodePackages.shout; # Added unknown; moved 2024-10-19
>    sky = throw "'sky' has been removed because its upstream website disappeared"; # Added 2024-07-21
>    SkypeExport = skypeexport; # Added 2024-06-12
> +  skypeforlinux = throw "Skype has been shut down in May 2025"; # Added 2025-05-05

> In May 2025, Skype will be retired. This change will impact both free and paid Skype users, but not Skype for Business.

I assume the package is not useful for "Skype for Business"?
