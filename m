From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] swhkd: init at unstable-2023-10-16
Date: Mon, 25 Dec 2023 22:03:54 +0000
Message-ID: <276788.rc1436158540@nixpkgs.nixlore.dev>
In-Reply-To: <276788.patch.5ea522dc0c2d@nixpkgs.nixlore.dev>
References: <276788@nixpkgs.nixlore.dev> <276788.patch.5ea522dc0c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276788#discussion_r1436158540
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = name;
> +    rev = version;
> +    hash = "sha256-K05v2xw7G/ZJsf62g696TOSZHMAOWf24sT9JcvvBNx0=";
> +  };
> +  cargoHash = "sha256-E5AE18CfeX1HI/FbGDFoUDsPyG/CpJrD+8Ky7c+EQUw=";
> +  meta = {
> +    description = "Sxhkd clone for Wayland (works on TTY and X11 too)";
> +    homepage = "https://github.com/waycrate/swhkd";

Consider also linking changelog https://github.com/waycrate/swhkd/blob/main/CHANGELOG.md
