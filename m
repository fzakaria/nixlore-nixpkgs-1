From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cagebreak: 2.3.1 -> 2.4.0
Date: Mon, 14 Apr 2025 19:09:28 +0000
Message-ID: <397785.rc2042781230@nixpkgs.nixlore.dev>
In-Reply-To: <397785.patch.35a51b5e9234@nixpkgs.nixlore.dev>
References: <397785@nixpkgs.nixlore.dev> <397785.patch.35a51b5e9234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397785#discussion_r2042781230
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cagebreak/package.nix b/pkgs/by-name/ca/cagebreak/package.nix
> @@ -83,15 +83,15 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = "https://github.com/project-repo/cagebreak";
>      description = "Wayland tiling compositor inspired by ratpoison";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ berbiche ];
> -    platforms = platforms.linux;
> -    changelog = "https://github.com/project-repo/cagebreak/blob/${version}/Changelog.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ berbiche ];

Since you're editing the file, may I request to be removed from the maintainers? I don't have any intentions of maintaining this package in the future.
It can be done in a separate PR, but I am quite lazy.
Thanks!
