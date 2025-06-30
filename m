From: "Redlonghead" <Redlonghead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pakku: init at 1.2.1
Date: Mon, 30 Jun 2025 16:05:18 +0000
Message-ID: <421153.rc2175434289@nixpkgs.nixlore.dev>
In-Reply-To: <421153.rc2174169123@nixpkgs.nixlore.dev>
References: <421153@nixpkgs.nixlore.dev> <421153.rc2174169123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421153#discussion_r2175434289
X-GitHub-Login: Redlonghead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  gradleBuildTask = "jvmJar";
> +
> +  nativeBuildInputs = [
> +    gradle
> +    makeWrapper
> +    installShellFiles
> +  ];

nvm it does work. Seems to be related to nom as I had to use nix-build directly for it to work instead of nom-build.
