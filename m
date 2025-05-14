From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-twister: init at 1.0.0
Date: Wed, 14 May 2025 07:50:27 +0000
Message-ID: <403332.rc2088301997@nixpkgs.nixlore.dev>
In-Reply-To: <403332.patch.17ae116c3e62@nixpkgs.nixlore.dev>
References: <403332@nixpkgs.nixlore.dev> <403332.patch.17ae116c3e62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403332#discussion_r2088301997
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-twister/package.nix b/pkgs/by-name/ta/taler-twister/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  libsodium,
> +  pkg-config,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "taler-twister";
> +  version = "0.14.0";

Please update this to the `1.0.0` version

```suggestion
  version = "1.0.0";
```
