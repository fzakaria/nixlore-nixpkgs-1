From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Tue, 03 Jun 2025 23:22:17 +0000
Message-ID: <413747.rc2125106578@nixpkgs.nixlore.dev>
In-Reply-To: <413747.patch.20058c63c0a9@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.patch.20058c63c0a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2125106578
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  version = "1.55.0";
> +  name = "nominal";
> +  src = fetchFromGitHub {
> +    owner = "nominal-io";
> +    repo = "nominal-client";
> +    rev = "537665d4dd4d0190640e7a08401e022b5e4ab2a8";
> +    hash = "sha256-rWJNqCxSa///i5fl32vANmQL1U69AtY/fU6M2lYlHhU=";
> +  };

swap this to `fetchPypi` after https://github.com/nominal-io/nominal-client/pull/361 is merged
