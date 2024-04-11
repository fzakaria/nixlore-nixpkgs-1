From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Thu, 11 Apr 2024 20:20:48 +0000
Message-ID: <303417.rc1561609077@nixpkgs.nixlore.dev>
In-Reply-To: <303417.patch.64e192d0ea23@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.patch.64e192d0ea23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1561609077
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -1,199 +1,20 @@
> [...]
> -      desktopName = "Bitwarden";
> -      categories = [ "Utility" ];
> -    })
> -  ];
> +  pname = "bitwarden-desktop";
> 
> -  meta = {
> -    changelog = "https://github.com/bitwarden/clients/releases/tag/${src.rev}";

Need a way to put this back into each platform's respective `meta`.
