From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 17:41:34 +0000
Message-ID: <299049.rc1567736295@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.e71d969ca7d0@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.e71d969ca7d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1567736295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/structuresynth/default.nix b/pkgs/development/libraries/structuresynth/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "structuresynth";
> +  version = "1.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "alemuntoni";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "structuresynth";
```
