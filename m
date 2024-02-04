From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-webkitgtk: init at unstable-2023-11-10
Date: Sun, 04 Feb 2024 03:53:15 +0000
Message-ID: <284887.rc1477172335@nixpkgs.nixlore.dev>
In-Reply-To: <284887.patch.c55f3fcf845b@nixpkgs.nixlore.dev>
References: <284887@nixpkgs.nixlore.dev> <284887.patch.c55f3fcf845b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284887#discussion_r1477172335
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix b/pkgs/applications/video/obs-studio/plugins/obs-webkitgtk.nix
> @@ -0,0 +1,51 @@
> [...]
> +, pkg-config
> +, ninja
> +, wrapGAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "obs-webkitgtk";
> +  version = "ddf230852c3c338e69b248bdf453a0630f1298a7";

```suggestion
  version = "unstable-2023-11-10";
```

We use the commit date prepended by unstable as version for unreleased versions.
