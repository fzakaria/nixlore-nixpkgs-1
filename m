From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsocks: init at 1.0.4
Date: Sun, 24 Mar 2024 12:14:35 +0000
Message-ID: <296852.rc1536800757@nixpkgs.nixlore.dev>
In-Reply-To: <296852.patch.4d16584c4140@nixpkgs.nixlore.dev>
References: <296852@nixpkgs.nixlore.dev> <296852.patch.4d16584c4140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296852#discussion_r1536800757
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsocks/package.nix b/pkgs/by-name/mi/microsocks/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "rofl0r";
> +    repo = "microsocks";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-cB2XMWjoZ1zLAmAfl/nqjdOyBDKZ+xtlEmqsZxjnFn0=";
> +  };
> +
> +  installPhase = ''

the install hooks are missing. If you overwrite the phase like that, they don't get triggered.
