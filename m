From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winterreise: init at 2.1
Date: Wed, 02 Jul 2025 19:15:44 +0000
Message-ID: <419741.rc2180804846@nixpkgs.nixlore.dev>
In-Reply-To: <419741.patch.7b7539257072@nixpkgs.nixlore.dev>
References: <419741@nixpkgs.nixlore.dev> <419741.patch.7b7539257072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419741#discussion_r2180804846
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winterreise/package.nix b/pkgs/by-name/wi/winterreise/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    libXmu
> +    xcbutilwm
> +    libxcb
> +  ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +  useFetchCargoVendor = true;

```suggestion

  useFetchCargoVendor = true;
```
