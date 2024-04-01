From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Mon, 01 Apr 2024 16:07:14 +0000
Message-ID: <300051.rc1546514109@nixpkgs.nixlore.dev>
In-Reply-To: <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1546514109
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vd/vdhcoapp/package.nix b/pkgs/by-name/vd/vdhcoapp/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +, ffmpeg
> +, callPackage
> +, filepicker ? callPackage ./filepicker.nix {}
> +, substituteAll
> +, makeWrapper
> +}:
> +
> +# This is an adaptation with buildNpmPackage based on https://github.com/milahu/nur-packages/commit/3022ffb3619182ffcd579194e1202e3978e4d55b

```suggestion
```
Unnecessary line
