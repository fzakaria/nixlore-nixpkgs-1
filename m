From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 2.0.6 -> 2.1.6
Date: Thu, 29 Aug 2024 07:25:04 +0000
Message-ID: <335619.rc1735702362@nixpkgs.nixlore.dev>
In-Reply-To: <335619.patch.40664f7655f8@nixpkgs.nixlore.dev>
References: <335619@nixpkgs.nixlore.dev> <335619.patch.40664f7655f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335619#discussion_r1735702362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -18,12 +19,29 @@
> [...]
> +    cargoDeps = drv.cargoDeps.overrideAttrs (lib.const {
> +      inherit src;
> +      name = "tauri-${version}-vendor.tar.gz";
> +      outputHash = "sha256-BrIH0JkGMp68O+4B+0g7X3lSdNSPXo+otlBgslCzPZE=";
> +    });
> +  });
> +
> +  esbuild_21-5 = let version = "0.21.5";

Missing lime break after the let
