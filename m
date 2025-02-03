From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.13.2 -> 1.16.2
Date: Mon, 03 Feb 2025 08:05:04 +0000
Message-ID: <379002.rc1938940891@nixpkgs.nixlore.dev>
In-Reply-To: <379002.patch.8bf44b3e8815@nixpkgs.nixlore.dev>
References: <379002@nixpkgs.nixlore.dev> <379002.patch.8bf44b3e8815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379002#discussion_r1938940891
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
> @@ -13,78 +13,68 @@
> [...]
>    passthru.updateScript = nix-update-script { };
>  
>    src = fetchFromGitHub {
>      owner = "containers";
>      repo = "podman-desktop";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-07lf9jy22JUT+Vc5y9Tu1nkWaXU5RTdu3GibcvQsSs8=";
> +    sha256 = "sha256-NKUlWF0P0C1clT6KqQu36J0GnVxpvp77sgp7FMCdW5Y=";

```suggestion
    hash = "sha256-NKUlWF0P0C1clT6KqQu36J0GnVxpvp77sgp7FMCdW5Y=";
```
