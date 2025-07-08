From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnpypp: init at 0-unstable-2025-06-22
Date: Tue, 08 Jul 2025 03:09:36 +0000
Message-ID: <422095.rc2191384829@nixpkgs.nixlore.dev>
In-Reply-To: <422095.patch.1d7f1c633b92@nixpkgs.nixlore.dev>
References: <422095@nixpkgs.nixlore.dev> <422095.patch.1d7f1c633b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422095#discussion_r2191384829
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnpypp/package.nix b/pkgs/by-name/cn/cnpypp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  boost,
> +  libzip,
> +  range-v3,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenv.mkDerivation {
```

unused
