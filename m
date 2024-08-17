From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microfetch: 0.3.3 -> 0.4.0
Date: Sat, 17 Aug 2024 17:45:03 +0000
Message-ID: <335331.rc1720809908@nixpkgs.nixlore.dev>
In-Reply-To: <335331.patch.6d0458f91678@nixpkgs.nixlore.dev>
References: <335331@nixpkgs.nixlore.dev> <335331.patch.6d0458f91678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335331#discussion_r1720809908
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microfetch/package.nix b/pkgs/by-name/mi/microfetch/package.nix
> @@ -6,22 +6,21 @@
> [...]
> -  cargoHash = "sha256-J+S6XIMUcWj4jXABQinEDx6dRG5Byc2UxJoKj2y1tQU=";
> +  cargoHash = "sha256-bu3fX6tTJLHjMbwYvoCqqAvKONmtuMaV0PdvrZf5WbY=";
>  
>    meta = {
>      description = "Microscopic fetch script in Rust, for NixOS systems";
>      homepage = "https://github.com/NotAShelf/microfetch";
>      license = lib.licenses.gpl3Only;
> -    maintainers = with lib.maintainers; [ nydragon ];

Let's not remove the maintainers attribute in the version update commit
