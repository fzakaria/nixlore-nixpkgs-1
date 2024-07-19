From: "socksy" <socksy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friction-graphics: init at 1.0.0-rc.3
Date: Fri, 19 Jul 2024 23:14:09 +0000
Message-ID: <322957.rc1685105099@nixpkgs.nixlore.dev>
In-Reply-To: <322957.rc1681757039@nixpkgs.nixlore.dev>
References: <322957@nixpkgs.nixlore.dev> <322957.rc1681757039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322957#discussion_r1685105099
X-GitHub-Login: socksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  version = "0.9.6";
> +  src = fetchgit {
> +    url = "https://github.com/friction2d/friction";
> +    rev = version;
> +    sha256 = "sha256-QjwkijsTAEEN1VqGtIfsNsHTM1DIRUp+hfABuXoj+nU=";
> +    fetchSubmodules = true;
> +  };
> +  buildInputs = [

ack, PEBKAC, I had a typo when I was trying to get submodules to work with fetchFromGitHub. Thanks for the prompt
