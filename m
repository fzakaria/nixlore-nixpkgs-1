From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rp2: init at 1.5.0
Date: Thu, 24 Oct 2024 08:03:30 +0000
Message-ID: <297164.rc1814477973@nixpkgs.nixlore.dev>
In-Reply-To: <297164.patch.4f2ff352c128@nixpkgs.nixlore.dev>
References: <297164@nixpkgs.nixlore.dev> <297164.patch.4f2ff352c128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297164#discussion_r1814477973
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rp2/package.nix b/pkgs/by-name/rp/rp2/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "eprbell";
> +    repo = "rp2";
> +    rev = version;
> +    hash = "sha256-lNi2BBOZ5jX4NVufen0d+h2VZEwT51+B6nwM2xLPo7M=";
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [ setuptools ];

```suggestion
  build-system = with python3Packages; [ setuptools ];
```
