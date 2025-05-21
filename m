From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.google-cloud-bigquery: 0.31.0 -> 0.33.0
Date: Wed, 21 May 2025 22:56:32 +0000
Message-ID: <409528.rc2101320089@nixpkgs.nixlore.dev>
In-Reply-To: <409528@nixpkgs.nixlore.dev>
References: <409528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409528#discussion_r2101320089
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-bigquery-magics/default.nix b/pkgs/development/python-modules/python-bigquery-magics/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    pydata-google-auth
> +    tqdm
> +  ];
> +
> +  pythonImportsCheck = [
> +    "bigquery_magics"
> +  ];
> +

Have you tried running the tests?
