From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update to freeoffice/softmaker-office 2024
Date: Tue, 03 Dec 2024 13:48:00 +0000
Message-ID: <335639.rc1867752356@nixpkgs.nixlore.dev>
In-Reply-To: <335639.patch.7156ded62e65@nixpkgs.nixlore.dev>
References: <335639@nixpkgs.nixlore.dev> <335639.patch.7156ded62e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335639#discussion_r1867752356
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/softmaker/freeoffice.nix b/pkgs/applications/office/softmaker/freeoffice.nix
> @@ -5,9 +5,9 @@
> [...]
>    # and nixpkgs is not in sync yet.
>  , officeVersion ? {
> -  version = "1054";
> -  edition = "2021";
> -  hash = "sha256-dqmJUm0Qi1/GzGrI4OCHo1LwQ5KxMwZZw5EsYTMF6XU=";
> +  version = "1220";
> +  edition = "2024";
> +  hash = "sha256-F1Srm3/4UPifYls21MhjbpxSyLaT0gEVzEMQF0gIzi0=";

```suggestion
  hash = "sha256-LJG/As4Ymm63iBFTzs8nGAaA+Y1yGkQoX2+2O4zs6n4=";
```
