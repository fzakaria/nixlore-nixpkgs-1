From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 21:08:03 +0000
Message-ID: <299049.rc1567943285@nixpkgs.nixlore.dev>
In-Reply-To: <299049.rc1567744739@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.rc1567744739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1567943285
X-GitHub-Login: nim65s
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

Hum, here, I iuse the meshlab submodule, as upstream is basically rebuilding meshlab to get pymeshlab.
I wasn't able to do otherwise yet, so I think this should be fixed upstream first. But I would be glad if anybody find another solution !
