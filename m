From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] energyplus: init at 24.1.0
Date: Sun, 28 Apr 2024 09:30:30 +0000
Message-ID: <306971.rc1582070352@nixpkgs.nixlore.dev>
In-Reply-To: <306971.patch.813d93b2c9c6@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev> <306971.patch.813d93b2c9c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971#discussion_r1582070352
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/energyplus/package.nix b/pkgs/by-name/en/energyplus/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-g8lWijcZvNkFclSiStU+7HWfm+F8LobP2kIJNV6zczE=";
> +  };
> +
> +  buildInputs = [
> +    cmake
> +    python3

At least cmake should be in nativeBuildInputs.
