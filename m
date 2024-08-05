From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Update octoprint plugins
Date: Mon, 05 Aug 2024 17:04:54 +0000
Message-ID: <319931.rc1704408999@nixpkgs.nixlore.dev>
In-Reply-To: <319931.patch.2483b8af3dc5@nixpkgs.nixlore.dev>
References: <319931@nixpkgs.nixlore.dev> <319931.patch.2483b8af3dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319931#discussion_r1704408999
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -261,6 +386,27 @@ in
> [...]
> +      rev = version;
> +      sha256 = "sha256-waNCTjAZwdBfhHyJCG2La7KTnJ8MDVuX1JLetFB5bS4=";
> +    };
> +
> +    propagatedBuildInputs = with super; [ psutil  ];
> +
> +    meta = with lib; {
> +      description = "Plugin that extracts thumbnails from uploaded gcode files sliced by PrusaSlicer.";

```suggestion
      description = "Plugin that extracts thumbnails from uploaded gcode files sliced by PrusaSlicer";
```
