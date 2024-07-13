From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandoc-latex-environment: init at 1.1.6.4
Date: Sat, 13 Jul 2024 00:22:02 +0000
Message-ID: <326672.rc1676573827@nixpkgs.nixlore.dev>
In-Reply-To: <326672@nixpkgs.nixlore.dev>
References: <326672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326672#discussion_r1676573827
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feather-format/default.nix b/pkgs/development/python-modules/feather-format/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-RfZ+N0XTlNTxYMptY2u/1Pi2jQEZncFkm25IfT6HiQM=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [ pyarrow ];
> +
> +  pythonImportsCheck = [ "feather" ];
> +

Please disable tests explicitly.
