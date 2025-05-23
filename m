From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic-unwrapped: 2.16.1 -> 2.17.0
Date: Fri, 23 May 2025 18:55:15 +0000
Message-ID: <410216.rc2105247185@nixpkgs.nixlore.dev>
In-Reply-To: <410216.patch.9a7782a6b325@nixpkgs.nixlore.dev>
References: <410216@nixpkgs.nixlore.dev> <410216.patch.9a7782a6b325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410216#discussion_r2105247185
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
> @@ -3,12 +3,11 @@
>    stdenv,
>    fetchFromGitHub,
>    nix-update-script,
> -  pnpm_9,
> +  pnpm_10,

If this builds with current pnpm, then we don't need to pin a specific version.
```suggestion
  pnpm,
```
