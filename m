From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrml2scad: init at 2023-02-06
Date: Thu, 21 Aug 2025 09:07:08 +0000
Message-ID: <390645.rc2290414285@nixpkgs.nixlore.dev>
In-Reply-To: <390645.patch.f69dd2c9405b@nixpkgs.nixlore.dev>
References: <390645@nixpkgs.nixlore.dev> <390645.patch.f69dd2c9405b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390645#discussion_r2290414285
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrml2scad/package.nix b/pkgs/by-name/vr/vrml2scad/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "agausmann";
> +    repo = "vrml2scad";
> +    rev = "52f47732e9f8c155d2d300c1e6d7d57f83bff744";
> +    hash = "sha256-/U3hyL+z6CxCO872c+160MJ4k6yZSkZDrk4rGgTG8Vc=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
no need
