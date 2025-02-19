From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Wed, 19 Feb 2025 07:40:04 +0000
Message-ID: <371541.rc1961121025@nixpkgs.nixlore.dev>
In-Reply-To: <371541.rc1960760448@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.rc1960760448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1961121025
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    changelog = "https://github.com/petl-developers/petl/releases/tag/${src.tag}";
> +    description = "Python Extract Transform and Load Tables of Data";
> +    longDescription = ''
> +      A general purpose Python package for extracting, transforming and loading
> +      tables of data.
> +    '';
> +    license = lib.licenses.mit;
> +    mainProgram = "petl";

Yes, https://github.com/petl-developers/petl/blob/1e77626f17f6a89697abd17fd9d98b2ad9ed41cb/setup.py#L13
