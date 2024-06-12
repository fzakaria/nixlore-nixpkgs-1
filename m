From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dazel: init at 0.0.42
Date: Wed, 12 Jun 2024 12:59:03 +0000
Message-ID: <319282.rc1636421116@nixpkgs.nixlore.dev>
In-Reply-To: <319282.patch.c727732f6602@nixpkgs.nixlore.dev>
References: <319282@nixpkgs.nixlore.dev> <319282.patch.c727732f6602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319282#discussion_r1636421116
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dazel/default.nix b/pkgs/development/tools/dazel/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-JE7+GS7DpuFoC2LK3dvYvjtOdzRxFMHzgZRfvrGBDtQ=";
> +  };
> +
> +  meta = {
> +    homepage = https://github.com/nadirizr/dazel;

Use a string instead of an URL literal.
