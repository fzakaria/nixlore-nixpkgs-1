From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drm_info: 2.3.0 -> 2.7.0
Date: Fri, 18 Oct 2024 01:12:29 +0000
Message-ID: <344022.rc1805684640@nixpkgs.nixlore.dev>
In-Reply-To: <344022.patch.54dcafdd3115@nixpkgs.nixlore.dev>
References: <344022@nixpkgs.nixlore.dev> <344022.patch.54dcafdd3115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344022#discussion_r1805684640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drm_info/package.nix b/pkgs/by-name/dr/drm_info/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meson,
> +  ninja,
> +  pkg-config,
> +  scdoc,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "drm_info";

```suggestion
  pname = "drm-info";
```
