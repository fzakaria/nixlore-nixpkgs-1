From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Tue, 08 Apr 2025 07:40:05 +0000
Message-ID: <396754.rc2032590704@nixpkgs.nixlore.dev>
In-Reply-To: <396754.rc2032532749@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev> <396754.rc2032532749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#discussion_r2032590704
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    python-dateutil
> +    pyyaml
> +  ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov
> +    pytest-repeat
> +    pytest-rerunfailures

now it works but not this way.
