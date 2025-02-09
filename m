From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zashboard: init at 1.62.1
Date: Sun, 09 Feb 2025 23:34:40 +0000
Message-ID: <380665.rc1948268822@nixpkgs.nixlore.dev>
In-Reply-To: <380665.patch.feaf343ab6f3@nixpkgs.nixlore.dev>
References: <380665@nixpkgs.nixlore.dev> <380665.patch.feaf343ab6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380665#discussion_r1948268822
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zashboard/package.nix b/pkgs/by-name/za/zashboard/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Dashboard Using Clash API";
> +    homepage = "https://github.com/Zephyruso/zashboard";

add changelog please
