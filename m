From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-output: init at 0.2.13
Date: Thu, 29 May 2025 09:36:24 +0000
Message-ID: <411825.rc2113586176@nixpkgs.nixlore.dev>
In-Reply-To: <411825.rc2112939690@nixpkgs.nixlore.dev>
References: <411825@nixpkgs.nixlore.dev> <411825.rc2112939690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411825#discussion_r2113586176
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-output/default.nix b/pkgs/development/python-modules/colcon-output/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    colcon
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest-cov

done
