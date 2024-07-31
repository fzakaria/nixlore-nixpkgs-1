From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdiskinfo: init at 0.2
Date: Wed, 31 Jul 2024 12:50:49 +0000
Message-ID: <325304.rc1698455847@nixpkgs.nixlore.dev>
In-Reply-To: <325304.patch.e06af365e31d@nixpkgs.nixlore.dev>
References: <325304@nixpkgs.nixlore.dev> <325304.patch.e06af365e31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325304#discussion_r1698455847
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  stdenv,
> +  smartmontools,
> +  fetchFromGitHub,
> +  cmake,
> +  qt6,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
