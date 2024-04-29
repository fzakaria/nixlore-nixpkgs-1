From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] energyplus: init at 24.1.0
Date: Mon, 29 Apr 2024 04:28:57 +0000
Message-ID: <306971.rc1582527517@nixpkgs.nixlore.dev>
In-Reply-To: <306971.rc1582070352@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev> <306971.rc1582070352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971#discussion_r1582527517
X-GitHub-Login: JasmineLowen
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

Thanks for the overall review! This makes total sense as well. I wasn't thinking about this
