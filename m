From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 2.0.6 -> 2.1.6
Date: Tue, 27 Aug 2024 12:27:10 +0000
Message-ID: <335619.rc1732753709@nixpkgs.nixlore.dev>
In-Reply-To: <335619.patch.40664f7655f8@nixpkgs.nixlore.dev>
References: <335619@nixpkgs.nixlore.dev> <335619.patch.40664f7655f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335619#discussion_r1732753709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -23,7 +23,24 @@
> [...]
> +    cargoDeps = drv.cargoDeps.overrideAttrs (lib.const {
> +      inherit src;
> +      name = "tauri-${version}-vendor.tar.gz";
> +      outputHash = "sha256-BrIH0JkGMp68O+4B+0g7X3lSdNSPXo+otlBgslCzPZE=";
> +    });
> +  });
> +
> +  esbuild-21-5 = let version = "0.21.5";

```suggestion
  esbuild_21-5 = let version = "0.21.5";
```
