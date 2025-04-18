From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-parallel-executor: init at 0.3.0
Date: Fri, 18 Apr 2025 02:34:23 +0000
Message-ID: <398423.rc2049922808@nixpkgs.nixlore.dev>
In-Reply-To: <398423.rc2041189435@nixpkgs.nixlore.dev>
References: <398423@nixpkgs.nixlore.dev> <398423.rc2041189435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398423#discussion_r2049922808
X-GitHub-Login: ethancedwards8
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

Yes. That is correct.
