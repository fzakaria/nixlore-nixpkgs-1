From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossdmk: init at 1.0.0
Date: Thu, 24 Apr 2025 03:51:11 +0000
Message-ID: <401066.rc2057423738@nixpkgs.nixlore.dev>
In-Reply-To: <401066.patch.c1bce31931e2@nixpkgs.nixlore.dev>
References: <401066@nixpkgs.nixlore.dev> <401066.patch.c1bce31931e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401066#discussion_r2057423738
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossdmk/package.nix b/pkgs/by-name/os/ossdmk/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 ./ossdmk $out/bin/ossdmk
> +    runHook postInstall
> +  '';
> +

should probably add nix-update-script { };
