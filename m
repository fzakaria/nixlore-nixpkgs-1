From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Tue, 06 May 2025 19:05:15 +0000
Message-ID: <401584.rc2076087524@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2076070797@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2076070797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2076087524
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "desktop";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-sGbjFPidPncCu9LqaeClrXoKQUzhbR1XbX8RoLuz+N8=";
> +  };
> +
> +  buildInputs = [
> +    kdePackages.extra-cmake-modules
> +    kdePackages.qtbase

Yes, they're not upstream Qt modules, they're separate projects from KDE, so that's where they should be.
