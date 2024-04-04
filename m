From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valeStyles: init
Date: Thu, 04 Apr 2024 05:25:02 +0000
Message-ID: <301204.rc1550939174@nixpkgs.nixlore.dev>
In-Reply-To: <301204.patch.c354f95643da@nixpkgs.nixlore.dev>
References: <301204@nixpkgs.nixlore.dev> <301204.patch.c354f95643da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301204#discussion_r1550939174
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/vale/styles.nix b/pkgs/tools/text/vale/styles.nix
> @@ -0,0 +1,118 @@
> [...]
> +    version = "0.2.1";
> +    src = fetchFromGitHub {
> +      owner = "errata-ai";
> +      repo = "alex";
> +      rev = "v${version}";
> +      hash = "sha256-xNF7se2FwKgNe5KYx/zvGWpIwBsBADYGH4JV1lUww+Q=";
> +    };
> +    meta.license = lib.licenses.mit;

Would be nice to also set `meta.homepage`/`meta.description` for these packages.
