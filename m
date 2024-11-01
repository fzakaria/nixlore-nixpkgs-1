From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surreal-engine: init at 2024-11-08
Date: Fri, 01 Nov 2024 22:37:41 +0000
Message-ID: <337069.rc1826350274@nixpkgs.nixlore.dev>
In-Reply-To: <337069.patch.8ac00765cae9@nixpkgs.nixlore.dev>
References: <337069@nixpkgs.nixlore.dev> <337069.patch.8ac00765cae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337069#discussion_r1826350274
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surreal-engine/package.nix b/pkgs/by-name/su/surreal-engine/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  stdenv,
> +  vulkan-loader,
> +  waylandpp,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "surreal-engine";
> +  version = "2024-08-31";

https://github.com/NixOS/nixpkgs/blob/51031f223c0f05491ae3e24d771ebc76821b6ae1/pkgs/README.md#versioning

```suggestion
  version = "0-unstable-2024-08-31";
```
