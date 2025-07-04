From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arftracksat: init at 1.0
Date: Fri, 04 Jul 2025 01:18:22 +0000
Message-ID: <288171.rc2184073385@nixpkgs.nixlore.dev>
In-Reply-To: <288171.patch.15a3516073a9@nixpkgs.nixlore.dev>
References: <288171@nixpkgs.nixlore.dev> <288171.patch.15a3516073a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288171#discussion_r2184073385
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arftracksat/package.nix b/pkgs/by-name/ar/arftracksat/package.nix
> @@ -0,0 +1,63 @@
> +{
> +  stdenv,
> +  fetchFromGitHub,
> +  lib,
> +  pkgs,

```suggestion
  cmake,
  mesa,
  tree,
  curl,
  curlpp,
  nlohmann_json,
  freeglut,
  libGL,
  mesa_glu,
  glm,
```
