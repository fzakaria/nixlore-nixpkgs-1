From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-parallel-executor: init at 0.3.0
Date: Fri, 18 Apr 2025 00:42:58 +0000
Message-ID: <398423.rc2049796744@nixpkgs.nixlore.dev>
In-Reply-To: <398423.rc2041189435@nixpkgs.nixlore.dev>
References: <398423@nixpkgs.nixlore.dev> <398423.rc2041189435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398423#discussion_r2049796744
X-GitHub-Login: bengsparks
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

I think @ethancedwards8 is referring to the same advice given to you at https://github.com/NixOS/nixpkgs/pull/396754#discussion_r2030712374.
