From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Tue, 10 Dec 2024 16:10:56 +0000
Message-ID: <358647.rc1878389436@nixpkgs.nixlore.dev>
In-Reply-To: <358647.rc1874818547@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.rc1874818547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r1878389436
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastapi-dls/package.nix b/pkgs/by-name/fa/fastapi-dls/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  inherit version;
> +  pyproject = false;
> +
> +  src = fetchFromGitLab {
> +    domain = "git.collinwebdesigns.de";
> +    owner = "oscar.krause";
> +    repo = "fastapi-dls";
> +    rev = "refs/tags/${version}";

Oh sure, I didn't pay attention.
