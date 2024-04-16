From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 17:49:23 +0000
Message-ID: <299049.rc1567744739@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.fc7d8b347a6d@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.fc7d8b347a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1567744739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pymeshlab/default.nix b/pkgs/applications/graphics/pymeshlab/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  version = "2023.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "cnr-isti-vclab";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-IOlRdXoUPOJt67g3HqsLchV5aL+JUEks2y1Sy+wpwsg=";
> +    fetchSubmodules = true;

Since we are not using them, why even download them?
