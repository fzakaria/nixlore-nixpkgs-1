From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lancedb: init at 0.3.3
Date: Wed, 13 Dec 2023 23:33:22 +0000
Message-ID: <266845.rc1425992132@nixpkgs.nixlore.dev>
In-Reply-To: <266845.patch.a383848a439a@nixpkgs.nixlore.dev>
References: <266845@nixpkgs.nixlore.dev> <266845.patch.a383848a439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266845#discussion_r1425992132
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Serverless vector database";
> +    homepage = "https://lancedb.github.io/lancedb/";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ elohmeier ];
> +  };

How about adding a `meta.mainProgram` so the package can be ran using `nix run`?
