From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plymouth-matrix-theme: init at 0.1.0-unstable-19-02-2017
Date: Fri, 17 May 2024 15:52:00 +0000
Message-ID: <312459.rc1605228169@nixpkgs.nixlore.dev>
In-Reply-To: <312459.patch.faf799b9d200@nixpkgs.nixlore.dev>
References: <312459@nixpkgs.nixlore.dev> <312459.patch.faf799b9d200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312459#discussion_r1605228169
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth-matrix-theme/package.nix b/pkgs/by-name/pl/plymouth-matrix-theme/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  unstableGitUpdater,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "plymouth-matrix-theme";
> +  version = "0.1.0-unstable-19-02-2017";
> +  src = fetchFromGitHub {

```suggestion
  version = "0.1.0-unstable-19-02-2017";

  src = fetchFromGitHub {
```
Skip a line after version.
