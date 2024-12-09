From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.10.0
Date: Mon, 09 Dec 2024 09:15:45 +0000
Message-ID: <357585.rc1875627261@nixpkgs.nixlore.dev>
In-Reply-To: <357585.rc1874579132@nixpkgs.nixlore.dev>
References: <357585@nixpkgs.nixlore.dev> <357585.rc1874579132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357585#discussion_r1875627261
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    version = "0.79.1";
> +    src = fetchFromGitHub {
> +      owner = "Textualize";
> +      repo = "textual";
> +      rev = "v${version}";
> +      hash = "sha256-laGhjlsFWcSgDnTjLSJMdfM6BRZTezIzFSsyVUhpr3Q=";
> +    };
> +  };

Hmm, using overridePythonAttrs seems to change the version of the derivation for textual. I had wondered why the version never changed.
