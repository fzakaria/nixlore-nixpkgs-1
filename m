From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loramon: init at 0.9.7
Date: Sat, 17 Feb 2024 15:06:07 +0000
Message-ID: <289391.rc1493350599@nixpkgs.nixlore.dev>
In-Reply-To: <289391.patch.ca242116af93@nixpkgs.nixlore.dev>
References: <289391@nixpkgs.nixlore.dev> <289391.patch.ca242116af93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289391#discussion_r1493350599
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loramon/package.nix b/pkgs/by-name/lo/loramon/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "markqvist";
> +    repo = "LoRaMon";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-94tXhuAoaS1y/zGz63PPqOayRylGK0Ei2a6H4/BCB30";
> +  };
> +

```suggestion
  nativeBuildInputs = with [
    setuptools
  ];

```
