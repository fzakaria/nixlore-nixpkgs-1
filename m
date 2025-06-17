From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Tue, 17 Jun 2025 21:22:22 +0000
Message-ID: <399266.rc2153190536@nixpkgs.nixlore.dev>
In-Reply-To: <399266.rc2148985096@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev> <399266.rc2148985096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#discussion_r2153190536
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overseerr/package.nix b/pkgs/by-name/ov/overseerr/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    rm -rf .next/cache
> +    popd
> +    runHook postBuild
> +  '';
> +
> +  distPhase = "true";
> +
> +  meta = {

Added :+1:
