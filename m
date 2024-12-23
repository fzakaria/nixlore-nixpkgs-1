From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: 1.12.0 -> 1.12.1
Date: Mon, 23 Dec 2024 21:01:27 +0000
Message-ID: <366584.rc1896119706@nixpkgs.nixlore.dev>
In-Reply-To: <366584.patch.7d43d6934168@nixpkgs.nixlore.dev>
References: <366584@nixpkgs.nixlore.dev> <366584.patch.7d43d6934168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366584#discussion_r1896119706
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix
> @@ -102,16 +105,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    };
>      updateScript = nix-update-script { };
>    };
>  
>    meta = {
>      description = "Lightweight and customizable notification daemon";
>      homepage = "https://dunst-project.org/";
> +    changelog = "https://github.com/dunst-project/dunst/blob/${finalAttrs.src.tag}/CHANGELOG.md";

https://github.com/NixOS/nixpkgs/issues/367739
