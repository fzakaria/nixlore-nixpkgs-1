From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sarabun-font:_stdenv_=E2=86=92_stdenvNoCC;_buil?= =?utf-8?q?dPhase_=E2=86=92_installPhase?=
Date: Mon, 16 Jun 2025 16:57:04 +0000
Message-ID: <417160.rc2150457743@nixpkgs.nixlore.dev>
In-Reply-To: <417160.patch.9ed0d85541f0@nixpkgs.nixlore.dev>
References: <417160@nixpkgs.nixlore.dev> <417160.patch.9ed0d85541f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417160#discussion_r2150457743
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sarabun-font/package.nix b/pkgs/by-name/sa/sarabun-font/package.nix
> @@ -1,10 +1,10 @@
> [...]
> +  stdenvNoCC,
>    fetchFromGitHub,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenvNoCC.mkDerivation {
>    pname = "sarabun";
>    version = "unstable-2018-08-24";

```suggestion
  version = "0-unstable-2018-08-24";
```

```suggestion
  version = "0-unstable-2018-08-24";
```

Versions must start with a digit, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning.
