From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2024.11 -> 2025.04
Date: Fri, 25 Apr 2025 07:54:29 +0000
Message-ID: <399269.rc2059746590@nixpkgs.nixlore.dev>
In-Reply-To: <399269.patch.8dcbab89fc47@nixpkgs.nixlore.dev>
References: <399269@nixpkgs.nixlore.dev> <399269.patch.8dcbab89fc47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399269#discussion_r2059746590
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koreader/package.nix b/pkgs/by-name/ko/koreader/package.nix
> @@ -42,7 +43,7 @@ stdenv.mkDerivation rec {
>      owner = "koreader";
>      rev = "v${version}";
>      fetchSubmodules = true;
> -    sha256 = "sha256-EI8UOQuwhJqcAp8QnLYhI0K+uV/7ZqxdHNk8mPkDWA0=";
> +    sha256 = "sha256-Kt00AZARfQjGY8FzDcQB8UaowWW2+KWyXJzexFNmZmM=";

```suggestion
    hash = "sha256-Kt00AZARfQjGY8FzDcQB8UaowWW2+KWyXJzexFNmZmM=";
```
