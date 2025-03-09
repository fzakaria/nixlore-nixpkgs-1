From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.asonic: init at 2.0.0
Date: Sun, 09 Mar 2025 17:16:44 +0000
Message-ID: <357578.rc1986373808@nixpkgs.nixlore.dev>
In-Reply-To: <357578.patch.ac4bda350c45@nixpkgs.nixlore.dev>
References: <357578@nixpkgs.nixlore.dev> <357578.patch.ac4bda350c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357578#discussion_r1986373808
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asonic/default.nix b/pkgs/development/python-modules/asonic/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-cw9Pk4DQBH48RA3d0C63k2V2hsiQqNx1bQI3r0nhki8=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "asonic" ];
> +

Please add a comment why the tests are not run, or enable tests using `nativeCheckInputs = [ pytestCheckHook ]`
