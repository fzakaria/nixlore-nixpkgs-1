From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] try: 0.2.0 -> 0.2.0-unstable-2025-02-25
Date: Fri, 16 May 2025 09:25:45 +0000
Message-ID: <407566.rc2092691573@nixpkgs.nixlore.dev>
In-Reply-To: <407566.patch.d058b730b751@nixpkgs.nixlore.dev>
References: <407566@nixpkgs.nixlore.dev> <407566.patch.d058b730b751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407566#discussion_r2092691573
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/try/package.nix b/pkgs/by-name/tr/try/package.nix
> @@ -1,37 +1,68 @@
> [...]
> +  gcc9,
> +  kmod,
> +  installShellFiles,
>  }:
>  stdenvNoCC.mkDerivation rec {
>    pname = "try";
> -  version = "0.2.0";
> +  version = "20250515-git";

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning for how to version none release versions of packages.
