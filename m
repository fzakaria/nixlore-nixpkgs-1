From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] met: init at 0.0.5
Date: Sun, 09 Mar 2025 15:04:41 +0000
Message-ID: <387282.rc1986345495@nixpkgs.nixlore.dev>
In-Reply-To: <387282.patch.fba094ef77a9@nixpkgs.nixlore.dev>
References: <387282@nixpkgs.nixlore.dev> <387282.patch.fba094ef77a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387282#discussion_r1986345495
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/met/package.nix b/pkgs/by-name/me/met/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-dl90ItX62FfDAzAHHBxp4ojegGCj2oMKl47BjsD2RU0=";
> +
> +  ldflags = [
> +    "-X=main.Version=${version}"
> +  ];
> +

add versionCheckHook and nix-update-script
