From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-parallel-executor: init at 0.3.0
Date: Mon, 21 Apr 2025 19:55:48 +0000
Message-ID: <398423.rc2052924296@nixpkgs.nixlore.dev>
In-Reply-To: <398423.rc2041189435@nixpkgs.nixlore.dev>
References: <398423@nixpkgs.nixlore.dev> <398423.rc2041189435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398423#discussion_r2052924296
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-parallel-executor/default.nix b/pkgs/development/python-modules/colcon-parallel-executor/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [
> +    "colcon_parallel_executor"
> +  ];
> +  pytestFlagsArray = [

Ok. It's done
