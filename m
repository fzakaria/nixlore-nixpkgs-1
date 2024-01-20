From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-term: unstable-2023-12-26 -> 0-unstable-2024-01-19
Date: Sat, 20 Jan 2024 00:45:30 +0000
Message-ID: <281864.rc1460093616@nixpkgs.nixlore.dev>
In-Reply-To: <281864.patch.2183dc904c92@nixpkgs.nixlore.dev>
References: <281864@nixpkgs.nixlore.dev> <281864.patch.2183dc904c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281864#discussion_r1460093616
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
> @@ -71,23 +69,33 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
>    meta = with lib; {
>      homepage = "https://github.com/pop-os/cosmic-term";
>      description = "Terminal for the COSMIC Desktop Environment";
>      license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ ahoneybun ];
> +    maintainers = with maintainers; [ ahoneybun nyanbinary ];

Could you move this change to a commit of it's own, as well as anything you don't regard as required for the version bump?
