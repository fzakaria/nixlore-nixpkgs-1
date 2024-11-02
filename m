From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uabea: init at 7
Date: Sat, 02 Nov 2024 09:47:15 +0000
Message-ID: <339981.rc1826536608@nixpkgs.nixlore.dev>
In-Reply-To: <339981.patch.cf9bf7dd1be9@nixpkgs.nixlore.dev>
References: <339981@nixpkgs.nixlore.dev> <339981.patch.cf9bf7dd1be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339981#discussion_r1826536608
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ua/uabea/package.nix b/pkgs/by-name/ua/uabea/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  dotnetCorePackages,
> +  fontconfig,
> +  gtk3,
> +  libICE,
> +  lib,
> +  libSM,
> +  libX11,
> +}:

I think you need to use the wrapGAppsHook3 to fix the gsettings error
