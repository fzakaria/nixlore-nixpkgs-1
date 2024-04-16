From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 17:46:12 +0000
Message-ID: <299049.rc1567741260@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.35fedceb8b3d@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.35fedceb8b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1567741260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libigl/package.nix b/pkgs/by-name/li/libigl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "libigl";
> +  version = "2.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = finalAttrs.pname;
> +    repo = finalAttrs.pname;

```suggestion
    owner = "libigl";
    repo = "libigl";
```
