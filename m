From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Tue, 09 Jan 2024 18:58:24 +0000
Message-ID: <279879.rc1446485695@nixpkgs.nixlore.dev>
In-Reply-To: <279879@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#discussion_r1446485695
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonsir/default.nix b/pkgs/development/python-modules/jsonsir/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "jsonsir" ];
> +
> +  # No tests in PyPi release
> +  doCheck = false;

There are tests in the GitHub repository, however it is not tagged so it seems the PyPi release is more reliable in this case.
