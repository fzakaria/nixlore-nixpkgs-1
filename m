From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 17:48:41 +0000
Message-ID: <299049.rc1567743927@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.fc7d8b347a6d@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.fc7d8b347a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1567743927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pymeshlab/default.nix b/pkgs/applications/graphics/pymeshlab/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pymeshlab";
> +  version = "2023.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "cnr-isti-vclab";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "pymeshlab";
```
