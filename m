From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Sat, 13 Sep 2025 01:34:09 +0000
Message-ID: <397284.rc2345743708@nixpkgs.nixlore.dev>
In-Reply-To: <397284.patch.c14fae8ce3cc@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev> <397284.patch.c14fae8ce3cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#discussion_r2345743708
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desktoppr/package.nix b/pkgs/by-name/de/desktoppr/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  swiftPackages,
> +  fetchFromGitHub,
> +  swift,
> +  swiftpm,
> +  lib,
> +}:
> +
> +swiftPackages.stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

Why `swiftPackages.stdenv.mkDerivation`?
