From: "Buer-Nahida" <Buer-Nahida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zashboard: init at 1.62.1
Date: Mon, 10 Feb 2025 12:46:19 +0000
Message-ID: <380665.rc1948995094@nixpkgs.nixlore.dev>
In-Reply-To: <380665.rc1948268822@nixpkgs.nixlore.dev>
References: <380665@nixpkgs.nixlore.dev> <380665.rc1948268822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380665#discussion_r1948995094
X-GitHub-Login: Buer-Nahida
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

Added.
