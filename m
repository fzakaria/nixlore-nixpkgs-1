From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] artichoke: init at 0-unstable-2025-06-01
Date: Mon, 09 Jun 2025 15:09:01 +0000
Message-ID: <414459.rc2135909039@nixpkgs.nixlore.dev>
In-Reply-To: <414459.patch.9ebbf272a7c5@nixpkgs.nixlore.dev>
References: <414459@nixpkgs.nixlore.dev> <414459.patch.9ebbf272a7c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414459#discussion_r2135909039
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artichoke/package.nix b/pkgs/by-name/ar/artichoke/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    rev = "7c35392d8c7622cd8ab8eccaee73d57633b2b901";
> +    hash = "sha256-7YPExT+5F+5MMk/yLfG4Rk8ZDwsYfVKlkvIroFB22No=";
> +  };
> +
> +  cargoHash = "sha256-cN70yYYKhktUoswow63ZXHvfFbXDo1rUrTWm22LluCM=";
> +
> +  nativeBuildInputs = [
> +    llvmPackages.clang

clang should be there I guess? Is it still needed after adding `bindgenHook`?
