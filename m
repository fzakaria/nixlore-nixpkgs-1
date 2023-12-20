From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morgen: 3.0.1 -> 3.1.6
Date: Wed, 20 Dec 2023 00:41:56 +0000
Message-ID: <274212.rc1432066952@nixpkgs.nixlore.dev>
In-Reply-To: <274212.patch.f6813efd67f2@nixpkgs.nixlore.dev>
References: <274212@nixpkgs.nixlore.dev> <274212.patch.f6813efd67f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274212#discussion_r1432066952
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/morgen/default.nix b/pkgs/applications/office/morgen/default.nix
> @@ -3,11 +3,11 @@
> [...]
> -  version = "3.0.1";
> +  version = "3.1.3";
>  
>    src = fetchurl {
> -    url = "https://download.todesktop.com/210203cqcj00tw1/morgen-${version}.deb";
> -    sha256 = "sha256-lj+V5mntZzED2ZS62Uwlt/vTXwSuwzXeuEw8y/bA6og=";
> +    url = "https://dl.todesktop.com/210203cqcj00tw1/versions/${version}/linux/deb";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";

there is a hash missmatch, probably because upstream changed :/
