From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cebra: init at 0.5.0
Date: Tue, 22 Apr 2025 23:29:21 +0000
Message-ID: <400673.rc2055018777@nixpkgs.nixlore.dev>
In-Reply-To: <400673.rc2054819591@nixpkgs.nixlore.dev>
References: <400673@nixpkgs.nixlore.dev> <400673.rc2054819591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400673#discussion_r2055018777
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cebra/default.nix b/pkgs/development/python-modules/cebra/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    requests
> +  ];
> +
> +  buildInputs = [
> +    python3Packages.setuptools
> +  ];
> +
> +  pythonRelaxDeps = [

ended up getting rid of it
