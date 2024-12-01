From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: init at 0.23.0
Date: Sun, 01 Dec 2024 03:00:03 +0000
Message-ID: <360354.rc1864714124@nixpkgs.nixlore.dev>
In-Reply-To: <360354.patch.65350680a0b8@nixpkgs.nixlore.dev>
References: <360354@nixpkgs.nixlore.dev> <360354.patch.65350680a0b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360354#discussion_r1864714124
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) pname version src;
> +    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";
> +    hash = "sha256-Lr/0GkWHvfDy/leRLxisuTzGPZYFo2beHq9UCl6XlDo=";
> +
> +    nativeBuildInputs = [
> +      yq
> +      moreutils

```suggestion
```
