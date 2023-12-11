From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-typify: init at 0.0.14
Date: Mon, 11 Dec 2023 11:34:27 +0000
Message-ID: <273252.rc1422339385@nixpkgs.nixlore.dev>
In-Reply-To: <273252.patch.2562649f2b5d@nixpkgs.nixlore.dev>
References: <273252@nixpkgs.nixlore.dev> <273252.patch.2562649f2b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273252#discussion_r1422339385
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-typify/package.nix b/pkgs/by-name/ca/cargo-typify/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "typify";
> +    rev = "v${version}";
> +    hash = "sha256-Clwm5hRjPPPRB6xpO8YOGpqnyNFtsSMkPbWBY3etPCI=";
> +  };
> +
> +  cargoHash = "sha256-balx5xOtrWwMOFeGQkYQ2f+lcGMCJvdPqE8rH9adkfU=";
> +
> +  cargoBuildFlags = [ "-p" "${pname}" ];

```suggestion
  cargoBuildFlags = [ "-p" "cargo-typify" ];
```
IMO it's a bit misleading to use `pname` here
