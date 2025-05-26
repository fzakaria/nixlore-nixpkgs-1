From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Mon, 26 May 2025 12:28:58 +0000
Message-ID: <361155.rc2107235687@nixpkgs.nixlore.dev>
In-Reply-To: <361155.rc2106616238@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev> <361155.rc2106616238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r2107235687
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-f/SS6mo5zIcNBN/FRMhRPMNOeB1BIqBhsAogjsmdjB0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    qt5.wrapQtAppsHook
> +    versionCheckHook

Awesome, thanks!
