From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factoriolab: init at 3.8.1
Date: Fri, 22 Nov 2024 22:00:22 +0000
Message-ID: <358014.rc1854778151@nixpkgs.nixlore.dev>
In-Reply-To: <358014.patch.307abfc3d8e2@nixpkgs.nixlore.dev>
References: <358014@nixpkgs.nixlore.dev> <358014.patch.307abfc3d8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358014#discussion_r1854778151
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factoriolab/package.nix b/pkgs/by-name/fa/factoriolab/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "factoriolab";
> +  version = "3.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "factoriolab";
> +    repo = "factoriolab";
> +    rev = "v${version}";

`refs/tags/v${version}` is safer
