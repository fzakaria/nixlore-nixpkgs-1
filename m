From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odoorpc: init at 0.10.1
Date: Sat, 01 Feb 2025 20:38:47 +0000
Message-ID: <375506.rc1938341733@nixpkgs.nixlore.dev>
In-Reply-To: <375506.patch.8e79614af67e@nixpkgs.nixlore.dev>
References: <375506@nixpkgs.nixlore.dev> <375506.patch.8e79614af67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375506#discussion_r1938341733
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/odoorpc/default.nix b/pkgs/development/python-modules/odoorpc/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "odoorpc";
> +  version = "0.10.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "OCA";
> +    repo = "odoorpc";
> +    rev = "v${version}";

please use tag
