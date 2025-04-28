From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.spsdk: 2.5.0 -> 2.6.1
Date: Mon, 28 Apr 2025 16:52:24 +0000
Message-ID: <402515.rc2064092011@nixpkgs.nixlore.dev>
In-Reply-To: <402515.rc2064063162@nixpkgs.nixlore.dev>
References: <402515@nixpkgs.nixlore.dev> <402515.rc2064063162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402515#discussion_r2064092011
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/t61codec/default.nix b/pkgs/development/python-modules/t61codec/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  pythonImportsCheck = [ "t61codec" ];
> +

Nice catch. Done.
