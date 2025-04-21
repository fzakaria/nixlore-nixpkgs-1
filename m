From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 11:31:18 +0000
Message-ID: <400430.rc2052289524@nixpkgs.nixlore.dev>
In-Reply-To: <400430.rc2052243699@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.rc2052243699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052289524
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  '';
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs =
> +    [
> +      buildPackages.perl540Packages.PodChecker # validate manuals (on build machine)
> +      buildPackages.perl540Packages.podlators # build manuals (on build machine)

I can't reproduce it, both `apparmor-parser` and `pkgsCross.aarch64-multiplatform.apparmor-parser` built fine on my machine (x86_64-linux).
