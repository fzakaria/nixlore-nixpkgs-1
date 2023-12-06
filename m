From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] normaliz: init at 3.10.1
Date: Wed, 06 Dec 2023 22:21:22 +0000
Message-ID: <272530.rc1418041948@nixpkgs.nixlore.dev>
In-Reply-To: <272530.r1768725262@nixpkgs.nixlore.dev>
References: <272530@nixpkgs.nixlore.dev> <272530.r1768725262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272530#discussion_r1418041948
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/normaliz/default.nix b/pkgs/applications/science/math/normaliz/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-nnSauTlS5R6wbaoGxR6HFacFYm5r4DAhoP9IVe4ajdc=";
> +  };
> +
> +  buildInputs = [ gmpxx ];
> +  nativeBuildInputs = [
> +    autoreconfHook
> +  ];

```suggestion
  buildInputs = [ 
    gmpxx 
  ];
  
  nativeBuildInputs = [
    autoreconfHook
  ];
```
