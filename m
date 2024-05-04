From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rawpy: init at 0.19.1
Date: Sat, 04 May 2024 15:48:07 +0000
Message-ID: <301017.rc1590008849@nixpkgs.nixlore.dev>
In-Reply-To: <301017.patch.ff94c03981cf@nixpkgs.nixlore.dev>
References: <301017@nixpkgs.nixlore.dev> <301017.patch.ff94c03981cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301017#discussion_r1590008849
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rawpy/default.nix b/pkgs/development/python-modules/rawpy/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    libraw
> +  ];
> +
> +  buildInputs = [
> +    cython

cython is not properly imported
