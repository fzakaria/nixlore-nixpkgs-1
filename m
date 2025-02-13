From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cljstyle: init at 0.17.642
Date: Thu, 13 Feb 2025 18:02:28 +0000
Message-ID: <381461.rc1954987228@nixpkgs.nixlore.dev>
In-Reply-To: <381461.patch.4f2c2da3956c@nixpkgs.nixlore.dev>
References: <381461@nixpkgs.nixlore.dev> <381461.patch.4f2c2da3956c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381461#discussion_r1954987228
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cljstyle/package.nix b/pkgs/by-name/cl/cljstyle/package.nix
> @@ -0,0 +1,55 @@
> +{
> +  lib,
> +  buildGraalvmNativeImage,
> +  fetchMavenArtifact,
> +  fetchurl,
> +  graalvmPackages,
> +}:

```suggestion
  versionCheckHook,
}:
```
