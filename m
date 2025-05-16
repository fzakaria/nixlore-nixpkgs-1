From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruqola: init at 2.5.0
Date: Fri, 16 May 2025 09:17:55 +0000
Message-ID: <405242.rc2092677608@nixpkgs.nixlore.dev>
In-Reply-To: <405242.patch.c2f043aafd2d@nixpkgs.nixlore.dev>
References: <405242@nixpkgs.nixlore.dev> <405242.patch.c2f043aafd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405242#discussion_r2092677608
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruqola/package.nix b/pkgs/by-name/ru/ruqola/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  extra-cmake-modules,
> +  kdePackages,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "ruqola";
> +  version = "2.5.0";

```suggestion
  version = "2.5.0";

```
