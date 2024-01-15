From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.fosphor: init at unstable-2024-03-23
Date: Mon, 15 Jan 2024 15:15:38 +0000
Message-ID: <280805.rc1452498583@nixpkgs.nixlore.dev>
In-Reply-To: <280805.patch.ac5f925c6cf9@nixpkgs.nixlore.dev>
References: <280805@nixpkgs.nixlore.dev> <280805.patch.ac5f925c6cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280805#discussion_r1452498583
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/fosphor/default.nix b/pkgs/development/gnuradio-modules/fosphor/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    hash = "sha256-nJEwWBZep5KX8eF+yA8QxDk07pcO7l3OSmKxXAU8KCs=";
> +  };
> +  disabledForGRafter = "3.11";
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ] ++ lib.optionals enableQt [

Same here.
