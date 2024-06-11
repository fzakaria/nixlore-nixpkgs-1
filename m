From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ondsel: init at 2024.1.0
Date: Tue, 11 Jun 2024 09:26:39 +0000
Message-ID: <292995.rc1634517067@nixpkgs.nixlore.dev>
In-Reply-To: <292995.rc1633425037@nixpkgs.nixlore.dev>
References: <292995@nixpkgs.nixlore.dev> <292995.rc1633425037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292995#discussion_r1634517067
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/ondsel.nix b/pkgs/applications/graphics/freecad/ondsel.nix
> @@ -0,0 +1,70 @@
> [...]
> +          repo = "freecad-feedstock";
> +          rev = "386fab80c8aaa3bb1b9454aee8695c959d642bac";
> +          hash = "sha256-H5LbcK5iXS+QFhMayvCDSfXk2ulc6BJXWVwv97nPH9o=";
> +          fetchSubmodules = true;
> +        };
> +      in
> +      ''
> +        cp ${feedstock}/recipe/branding/branding.xml $out/bin

Just saw the `build.sh` file. Putting an `.xml` into `/bin` is totally foreign to me, but if upstream does it then I guess it's fine? ¯\\\_(ツ)\_/¯
